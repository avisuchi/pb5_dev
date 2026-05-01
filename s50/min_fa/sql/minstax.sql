//drop table min.tr_stform_detl;
//
//drop table min.tr_stform;
//
//drop table min.df_stax ;
//
					
create table 	min.df_stax				
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	stax_ix			numeric(18,0)	not null								,
	stax_cd			varchar(15)												,
	stax_title		varchar(50)												,
	stax_rate		numeric(5,2)	not null								,
	surch_rate		numeric(5,2)											,
	stax_categ		varchar(20)												,
	stax_form_no	varchar(20)												,
	col_no			numeric(3,0)											,													
	notes				varchar(500)											,
	primary key (stax_ix)		
);


grant all on min.df_stax to min_user ;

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


// Customized views to be created in different Applications
// See the views in SampleStform.sql for a sample
//