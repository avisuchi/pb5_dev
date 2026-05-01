
alter table min.tr_mpurch add(st_ix numeric(18,0));

create table min.tr_stform
( min_uid	varchar(50) default current user,
  min_mid	varchar(50),
  min_stat	varchar(50),
  stform_ix	numeric(18,0) primary key,
  co_ix		numeric(18,0) references min.df_co( co_ix ),	
  ac_ix		numeric(18,0) references min.df_ac( ac_ix ),	
  form_slno	varchar(15),
  type_p_s	char(1),
  form_no	varchar(50),
  rcpt_dt	date,
  issu_dt	date,
  notes		varchar(500),
  tot_amt	numeric(14,2)
)
;
grant all on min.tr_stform to min_user
;


create table  min.tr_stform_detl
( stform_ix		numeric(18,0) references min.tr_stform( stform_ix ),  
  stform_detl_ix	numeric(18,0) primary key,
  slno			numeric(18,0),
  form_slno		varchar(15),
  form_no		varchar(50),
  module_id    numeric(4,0),
  doc_ix			numeric(18,0) unique,
  doc_no       varchar(15),
  doc_dt			date,
  doc_value		numeric(14,2),
  ord_module_id	numeric(4),	
  ord_ix			numeric(18,0),
  ord_no			varchar(25),
  ord_dt			date 	
)
;
grant all on min.tr_stform_detl to min_user
;
//drop view  min.vtr_stform_doc_list
//;
//drop view  min.vdf_stform_module
//;
//drop view	 min.vdf_stform_no
//;
//
create view min.vdf_stform_no 
as
select distinct st_decl_form_no form_no
  from min.df_st
;
grant all on min.vdf_stform_no to min_user
;

create view min.vdf_stform_module
as 
select
	(10) 			module_id,
	'Sales'		module_name,
	'S'			type_p_s
	from dummy
union all
 select
	(20) 			module_id,
	'Purchase'		module_name,
	'P'			type_p_s
	from dummy
;
grant select on min.vdf_stform_module to min_user
;


create view min.vtr_stform_doc_list
as 
select (10) as module_id,
	'S' as type_p_s,
	inv_ix as doc_ix,
	inv_no as doc_no,
	inv_dt as doc_dt,
	net_amt as doc_value,
	tr_inv.co_ix as co_ix,
	df_ac.ac_ix as ac_ix,
	ac_title,
	df_st.st_decl_form_no as form_no,
	'' as pb_cd,
	stform_ix,
	form_slno,
	(10) as ord_module_id,
	0 as ord_ix,
	' ' as ord_no,
	"date"(null) as ord_dt,
	' ' as rc_no 
from 	min.tr_inv,
		min.tr_stform_detl,
		min.df_st,
		min.df_ac,
		min.df_pty	 
where  tr_inv.inv_ix *= tr_stform_detl.doc_ix 
	and tr_inv.pty_ix=df_pty.pty_ix 
	and df_pty.ac_ix = df_ac.ac_ix	
	and tr_inv.st_ix=df_st.st_ix 
	and df_st.st_decl_form_no is not null 



union all



select (20) as module_id,
	'P' as type_p_s,
	mpurch_ix as doc_ix,
	tr_mpurch.doc_no as doc_no,
	tr_mpurch.doc_dt as doc_dt,
	net_amt as doc_value,
	tr_mpurch.co_ix as co_ix,
	df_ac.ac_ix as ac_ix,
	ac_title,
	df_st.st_decl_form_no as form_no,
	'' as pb_cd,stform_ix,
	form_slno,
	(20) as ord_module_id,
	0 as ord_ix,
	' ' as ord_no,
	"date"(null) as ord_dt,
	' ' as rc_no 
from min.tr_mpurch,
	min.tr_stform_detl,
	min.df_st,
	min.df_ac
where tr_mpurch.mpurch_ix*=tr_stform_detl.doc_ix 
and 	tr_mpurch.pty_ac_ix=df_ac.ac_ix 
and tr_mpurch.st_ix=df_st.st_ix 
and df_st.st_decl_form_no is not null
;
grant all on min.vtr_stform_doc_list to min_user
;
















INSERT INTO min.menu VALUES (
	1100058499,
	519003016389,
	'Stform Due Letter',
	NULL,
	'w_stform_due_letter',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	1100058500,
	519003016389,
	'Stform Issue List',
	NULL,
	'w_stform_issue_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	1100058498,
	519003016389,
	'Stform Issue/Receipt Entry',
	NULL,
	'w_tr_stform_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	1100058502,
	519003016389,
	'Stform Receipt List',
	NULL,
	'w_stform_receipts_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	1100058501,
	519003016389,
	'Stform Receivable',
	NULL,
	'w_stform_rcvbl',
	NULL,
	NULL);
commit ;
