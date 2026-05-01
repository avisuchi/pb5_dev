// Customized for individual Co.

drop view  min.vtr_stform_doc_list
;
drop view  min.vdf_stform_module
;
drop view	 min.vdf_stform_no
;

create view min.vdf_stform_no 
as
select distinct stax_form_no form_no
  from min.df_stax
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
;
grant select on min.vdf_stform_module to min_user
;


create view min.vtr_stform_doc_list
as 
select
	(10)								module_id, 
	'S'								type_p_s,
	bill_ix 							doc_ix,
	min.tr_bill.docno				doc_no,
	min.tr_bill.docdt				doc_dt,
	net_amt     					doc_value,
   min.tr_bill.co_ix				co_ix,
	min.df_ac.ac_ix				ac_ix,
	ac_title,
	min.df_stax.stax_form_no	form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(10)								ord_module_id,
	0									ord_ix,
	min.tr_bill.ord_no			ord_no,
	min.tr_bill.ord_dt	 		ord_dt,
	' ' 								rc_no				
from min.df_stax,
     min.df_ac,
	  min.df_pb	,
      min.tr_bill  LEFT OUTER JOIN min.tr_stform_detl ON min.tr_bill.bill_ix = min.tr_stform_detl.doc_ix
where min.tr_bill.cust_ix = min.df_ac.ac_ix
  and min.tr_bill.stax_ix = min.df_stax.stax_ix
  and min.df_stax.stax_form_no is not null 
  and min.tr_bill.pb_ix = min.df_pb.pb_ix

union all

select
	(10)								module_id, 
	'S'								type_p_s,
	sale_reg_ix    				doc_ix,
	min.tr_sale_reg.docno		doc_no,
	min.tr_sale_reg.docdt		doc_dt,
	net_amt     					doc_value,
   min.tr_sale_reg.co_ix		co_ix,
	min.df_ac.ac_ix				ac_ix,
	ac_title,
	min.df_stax.stax_form_no	form_no,
	pb_cd,
	stform_ix,
	form_slno,
	(20)								ord_module_id,
	0									ord_ix,
	' '                  		ord_no,
	date(null)           		ord_dt,
	' ' 								rc_no				
from min.df_stax,
     min.df_ac,
	  min.df_pb	,
      min.tr_sale_reg  LEFT OUTER JOIN min.tr_stform_detl ON min.tr_sale_reg.sale_reg_ix = min.tr_stform_detl.doc_ix
where min.tr_sale_reg.cust_ix = min.df_ac.ac_ix
  and min.tr_sale_reg.stax_ix = min.df_stax.stax_ix
  and min.df_stax.stax_form_no is not null 
  and min.tr_sale_reg.pb_ix = min.df_pb.pb_ix
grant all on min.vtr_stform_doc_list to min_user
;
