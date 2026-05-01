//drop table tr_stform_detl
//;
//drop table tr_stform
//;

create table tr_stform
( min_uid	number default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  stform_ix	number(18,0) constraint tr_stform_PK primary key,
  co_ix		number(18,0) constraint tr_stform_F1 
				references df_co( co_ix ),	
  ac_ix		number(18,0) constraint tr_stform_F2 
				references df_ac( ac_ix ),	
  form_slno	varchar2(15),
  type_p_s	char(1),
  form_no	varchar2(50),
  rcpt_dt	date,
  issu_dt	date,
  notes		varchar2(500),
  tot_amt	number(14,2)
)
;
grant all on tr_stform to min_user
;


create table tr_stform_detl
( stform_ix		number(18,0) not null constraint tr_stform_detl_F1 
					references tr_stform( stform_ix ),  
  stform_detl_ix	number(18,0) constraint tr_stform_detl_PK primary key,
  slno			number(18,0),
  form_slno		varchar2(15),
  form_no		varchar2(50),
  module_id    number(4,0),
  doc_ix			number(18,0) constraint tr_stform_detl_U1 unique,
  doc_no       varchar2(15),
  doc_dt			date,
  doc_value		number(14,2),
  ord_module_id	number(4),	
  ord_ix			number(18,0),
  ord_no			varchar2(25),
  ord_dt			date 	
)
;
grant all on tr_stform_detl to min_user
;


// Customized views to be created in different Applications
// See the views in GnbStform.sql for a sample
