// Customized for individual Co.

drop view  vtr_stform_doc_list
;
drop view  vdf_stform_module
;
drop view	 vdf_stform_no
;

create view vdf_stform_no 
as
select distinct st_decl_form_no form_no
  from min.df_st
;
grant all on vdf_stform_no to min_user
;

create view vdf_stform_module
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
grant select on vdf_stform_module to min_user
;


create view vtr_stform_doc_list
as 
select
	(10)								module_id, 
	'S'								type_p_s,
	inv_ix 							doc_ix,
	inv_no 							doc_no,
	inv_dt	 						doc_dt,
	bill_amt  					doc_value,
   min.tr_chal_inv.co_ix   	co_ix,
	min.df_ac.ac_ix				ac_ix,
	ac_title,
	min.df_st.st_decl_form_no	form_no,
	'' 								pb_cd,
	stform_ix,
	form_slno,
	(10)								ord_module_id,
	0									ord_ix,
	' '								ord_no,
	date(null)	    				ord_dt,
	' ' 								rc_no				
from min.tr_chal_inv,
     min.tr_stform_detl, 
	  min.df_st,
     min.df_ac
where min.tr_chal_inv.inv_ix *= min.tr_stform_detl.doc_ix
  and min.tr_chal_inv.cust_ix = min.df_ac.ac_ix
  and min.tr_chal_inv.st_ix = min.df_st.st_ix
  and min.df_st.st_decl_form_no is not null 

union all

select
	(20)								module_id, 
	'P'								type_p_s,
	purch_ix							doc_ix,
	docno 							doc_no,
	docdt	 					   	doc_dt,
	net_amt  				   doc_value,
   min.tr_purch.co_ix      	co_ix,
	min.df_ac.ac_ix				ac_ix,
	ac_title,
	min.df_st.st_decl_form_no	form_no,
	'' 								pb_cd,
	stform_ix,
	form_slno,
	(20)								ord_module_id,
	0									ord_ix,
	' '								ord_no,
	date(null)	    				ord_dt,
	' ' 								rc_no				
from min.tr_purch,
     min.tr_stform_detl, 
	  min.df_st,
     min.df_ac	
where min.tr_purch.purch_ix *= min.tr_stform_detl.doc_ix
  and min.tr_purch.suppl_ix = min.df_ac.ac_ix
  and min.tr_purch.st_ix = min.df_st.st_ix
  and min.df_st.st_decl_form_no is not null 


;
