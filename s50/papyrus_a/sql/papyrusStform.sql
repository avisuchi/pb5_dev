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
union 
select
	(20) 			module_id,
	'CST Sales'	module_name,
	'S'			type_p_s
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
	inv_nett_amt					doc_value,
   min.tr_inv.co_ix				co_ix,
	min.df_ac_z.ac_ix				ac_ix,
	ac_title,
	min.df_st.st_decl_form_no	form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(10)								ord_module_id,
	0									ord_ix,
	' '								ord_no,
	date(null)	    				ord_dt,
	' ' 								rc_no				
from 
	  min.df_cust,
	  min.df_st,
     min.df_ac_z,
	  min.df_pb_z	,
  min.tr_inv  LEFT OUTER JOIN min.tr_stform_detl  ON min.tr_inv.inv_ix = min.tr_stform_detl.doc_ix
where 
    min.tr_inv.cust_ix = min.df_cust.cust_ix
  and min.tr_inv.st_ix = min.df_st.st_ix
  and min.df_cust.ac_ix = min.df_ac_z.ac_ix
  and min.tr_inv.pb_ix = min.df_pb_z.pb_ix
  and min.df_st.st_decl_form_no is not null 
union
select
	(20)								module_id, 
	'S'								type_p_s,
	bill_ix 							doc_ix,
	min.tr_cst_bill.doc_no 		doc_no,
	min.tr_cst_bill.doc_dt	 	doc_dt,
	amt								doc_value,
   min.tr_cst_bill.co_ix		co_ix,
	min.df_ac_z.ac_ix				ac_ix,
	ac_title,
	min.tr_cst_bill.decl_form_no	form_no,
	' '								pb_cd,
	stform_ix,
	form_slno,
	(10)								ord_module_id,
	0									ord_ix,
	' '								ord_no,
	date(null)	    				ord_dt,
	' ' 								rc_no				
from min.df_cust,
	  min.df_ac_z,
          min.tr_cst_bill  LEFT OUTER JOIN min.tr_stform_detl  ON min.tr_cst_bill.bill_ix = min.tr_stform_detl.doc_ix
where 
        min.tr_cst_bill.cust_ix = min.df_cust.cust_ix
    and min.df_cust.ac_ix = min.df_ac_z.ac_ix
    and min.tr_cst_bill.decl_form_no is not null 
;


grant all on vtr_stform_doc_list to min_user
;
