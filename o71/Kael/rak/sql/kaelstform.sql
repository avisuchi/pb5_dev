drop view vtr_stform_doc_list
;
drop view vdf_stform_module
;

create view vdf_stform_module
as 
select
	(1) 			module_id,
	'Spares Sales'	module_name,
	'S'			type_p_s
	from dual
union
select
	(2) 			module_id,
	'Spares Purchases'	module_name,
	'P'			type_p_s
	from dual
union
select
	(3) 			module_id,
	'PowerTiller Sales'	module_name,
	'S'			type_p_s
	from dual
;
--not required for system object (all)
grant select on vdf_stform_module to min_user;

drop view vtr_stform_doc_list
;
create view vtr_stform_doc_list
as 
select
	(1)			module_id, 
	'S'			type_p_s,
	spbl_ix 		doc_ix,
	ref_no 		doc_no,
	spbl_date 	doc_dt,
	tot_spbl_inv			doc_value,
   min.tr_pt_spbl.co_ix co_ix,
	min.df_ac.ac_ix 		ac_ix,
	ac_title,
	min.df_pt_stax.form_no	form_no,
	'' 			pb_cd,
	stform_ix,
	form_slno,
   (0) 					ord_module_id,
   (0) 	ord_ix,
	'' 					ord_no,
	to_date('01-01-1900','dd-mm-YYYY') 		ord_dt   
from min.tr_pt_spbl,
     min.tr_stform_detl, 
	  min.df_pt_cust,
	  min.df_pt_stax,
     min.df_ac
where min.tr_pt_spbl.spbl_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_pt_spbl.cust_ix = min.df_pt_cust.cust_ix
  and min.tr_pt_spbl.stax_ix = min.df_pt_stax.stax_ix
  and min.df_pt_cust.ac_ix = min.df_ac.ac_ix
  and min.df_pt_stax.form_no is not null
union
select
	(2)			module_id, 
	'P'			type_p_s,
	spblps_ix 		doc_ix,
	ref_no 		doc_no,
	min.tr_pt_spblps.doc_dt,
	supp_tot_amt	doc_value,
   co_ix,
	min.df_ac.ac_ix,
	ac_title,
	min.df_pt_stax.form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(0) 					ord_module_id,
   (0) 	ord_ix,
	'' 					ord_no,
	to_date('01-01-1900','dd-mm-YYYY') 		ord_dt
from min.tr_pt_spblps,
     min.tr_stform_detl, 
	  min.df_pt_supp,
	  min.df_pt_stax,
     min.df_ac,
	  min.df_pb	
where min.tr_pt_spblps.spblps_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_pt_spblps.supp_ix = min.df_pt_supp.supp_ix
  and min.tr_pt_spblps.stax_ix = min.df_pt_stax.stax_ix
  and min.tr_pt_spblps.pb_ix = min.df_pb.pb_ix
  and min.df_pt_supp.ac_ix = min.df_ac.ac_ix
  and min.df_pt_stax.form_no is not null
union
select
	(3)			module_id, 
	'S'			type_p_s,
	ptbl_ix 		doc_ix,
	invoice_no	doc_no,
	invoice_dt 	doc_dt,
	cust_inv_amt	doc_value,
   min.tr_pt_bl.co_ix,
	min.df_ac.ac_ix,
	ac_title,
	min.df_pt_stax.form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(0) 					ord_module_id,
   (0) 	ord_ix,
	'' 					ord_no,
	to_date('01-01-1900','dd-mm-YYYY') 		ord_dt
from min.tr_pt_bl,
     min.tr_stform_detl, 
	  min.df_pt_cust,
	  min.df_pt_stax,
     min.df_ac,
	  min.df_pb,
	  min.df_pt_rt		
where min.tr_pt_bl.ptbl_ix = min.tr_stform_detl.doc_ix(+)
  and min.tr_pt_bl.cust_ix = min.df_pt_cust.cust_ix
  and min.tr_pt_bl.rt_ix = min.df_pt_rt.rt_ix
  and min.df_pt_rt.stax_ix = min.df_pt_stax.stax_ix
  and min.df_pt_rt.pb_ix = min.df_pb.pb_ix
  and min.df_pt_cust.ac_ix = min.df_ac.ac_ix
  and min.df_pt_stax.form_no is not null
;
grant all on vtr_stform_doc_list to min_user
;

