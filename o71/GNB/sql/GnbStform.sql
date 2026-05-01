drop view  vtr_stform_doc_list
;
drop view  vdf_stform_module
;
drop view	 vdf_stform_no
;

create view vdf_stform_no 
as
select distinct form_no 
  from min.df_gnb_stax
;
grant all on vdf_stform_no to min_user
;

create view vdf_stform_module
as 
select
	(10) 			module_id,
	'Principal Purchases (Spares)'	module_name,
	'P'			type_p_s
	from min.df_co
union
select 
	(20) 			module_id,
	'Local Purchases (Spares)'	module_name,
	'P'			type_p_s
	from min.df_co
union
select
	(30) 			module_id,
	'Sales (Spares)'	module_name,
	'S'			type_p_s
	from min.df_co
union
select
	(40) 			module_id,
	'Sales (SPW)'	module_name,
	'S'			type_p_s
	from min.df_co
;
grant select on vdf_stform_module to min_user
;


drop view  vtr_stform_doc_list
;
create view vtr_stform_doc_list
as 
select
	(10)			module_id, 
	'P'			type_p_s,
	purc_ix 		doc_ix,
	ref_no 		doc_no,
	inv_dt	 	doc_dt,
	inv_value	doc_value,
   min.tr_gnb_sppu_purc.co_ix		co_ix,
	min.df_ac.ac_ix					ac_ix,
	ac_title,
	min.df_gnb_stax.form_no			form_no,
	'' pb_cd,
	stform_ix,
	form_slno,
	(10)									ord_module_id,
	min.tr_gnb_sppu_purc.ind_ix	ord_ix,
	ind_no								ord_no,
	ind_dt								ord_dt,
	rc_no,
   min.df_gnb_stax.stax_ix			stax_ix				
from min.tr_gnb_sppu_purc,
     min.tr_stform_detl, 
	  min.df_gnb_supp,
	  min.df_gnb_stax,
     min.df_ac,
     min.tr_gnb_sppu_ind	
where min.tr_gnb_sppu_purc.purc_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_gnb_sppu_purc.supp_ix = min.df_gnb_supp.supp_ix
  and min.tr_gnb_sppu_purc.ind_ix = min.tr_gnb_sppu_ind.ind_ix(+)
  and min.tr_gnb_sppu_purc.stax_ix = min.df_gnb_stax.stax_ix
  and min.df_gnb_supp.ac_ix = min.df_ac.ac_ix
  and min.df_gnb_stax.form_no is not null 
union all
select
	(20)			module_id, 
	'P'			type_p_s,
	lpur_ix 		doc_ix,
	ref_no 		doc_no,
	bl_pass_dt 	doc_dt,
	bill_value	doc_value,
   min.tr_gnb_sppu_lpur.co_ix		co_ix,
	min.df_ac.ac_ix					ac_ix,
	ac_title,
	min.df_gnb_stax.form_no			form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(20)			ord_module_id,
	(0)			ord_ix,
	''				ord_no,
	to_date('','dd-mm-YYYY')  	ord_dt,
	rc_no,
   min.df_gnb_stax.stax_ix			stax_ix	
from min.tr_gnb_sppu_lpur,
     min.tr_stform_detl, 
	  min.df_gnb_supp,
	  min.df_gnb_stax,
     min.df_ac,
	  min.df_pb	
where min.tr_gnb_sppu_lpur.lpur_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_gnb_sppu_lpur.supp_ix = min.df_gnb_supp.supp_ix
  and min.tr_gnb_sppu_lpur.stax_ix = min.df_gnb_stax.stax_ix
  and min.tr_gnb_sppu_lpur.pb_ix = min.df_pb.pb_ix
  and min.df_gnb_supp.ac_ix = min.df_ac.ac_ix
  and min.df_gnb_stax.form_no is not null
union all
select
	(30)			module_id, 
	'S'			type_p_s,
	spbl_ix 		doc_ix,
	spbl_no 		doc_no,
	spbl_date 	doc_dt,
	tot_spbl_inv	doc_value,
   min.tr_gnb_spbl.co_ix			co_ix,
	min.df_ac.ac_ix					ac_ix,
	ac_title,
	min.df_gnb_stax.form_no			form_no,
	'' pb_cd,
	stform_ix,
	form_slno,
	(30)			ord_module_id,
	min.tr_gnb_spbl.ord_ix,
	min.tr_gnb_ord.ord_no,
	min.tr_gnb_ord.ord_dt,
	'' rc_no,
   min.df_gnb_stax.stax_ix			stax_ix	
from min.tr_gnb_spbl,
     min.tr_stform_detl, 
	  min.df_gnb_cust,
	  min.df_gnb_stax,
     min.df_ac,
	  min.tr_gnb_ord
where min.tr_gnb_spbl.spbl_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_gnb_spbl.cust_ix = min.df_gnb_cust.cust_ix
  and min.tr_gnb_spbl.ord_ix = min.tr_gnb_ord.ord_ix(+)
  and min.tr_gnb_spbl.stax_ix = min.df_gnb_stax.stax_ix
  and min.df_gnb_cust.ac_ix = min.df_ac.ac_ix
  and min.df_gnb_stax.form_no is not null
union all
select
	(40)			module_id, 
	'S'			type_p_s,
	wsbl_ix 		doc_ix,
	wsbl_no 		doc_no,
	wsbl_dt 		doc_dt,
	bill_value	doc_value,
   min.tr_gnb_w_wsbl.co_ix			co_ix,
	min.df_ac.ac_ix					ac_ix,
	ac_title,
	min.df_gnb_stax.form_no			form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(40)			ord_module_id,
	(0) 			ord_ix,
	''	    		ord_no,
	to_date('','dd-mm-YYYY')  		ord_dt,
	'' rc_no,
   min.df_gnb_stax.stax_ix			stax_ix	
from min.tr_gnb_w_wsbl,
     min.tr_stform_detl,
	  min.df_gnb_stax,
	  min.df_gnb_cust,
     min.df_ac,
	  min.df_pb	
where min.tr_gnb_w_wsbl.wsbl_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_gnb_w_wsbl.stax_ix = min.df_gnb_stax.stax_ix
  and min.tr_gnb_w_wsbl.cust_ix = min.df_gnb_cust.cust_ix
  and min.df_gnb_cust.ac_ix = min.df_ac.ac_ix
  and min.tr_gnb_w_wsbl.pb_ix = min.df_pb.pb_ix	
  and min.df_gnb_stax.form_no is not null
;
grant all on vtr_stform_doc_list to min_user
;
