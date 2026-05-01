//w_purch_gst_reg fa posting cgst_amt,sgst_amt

alter table min.tr_purch_detl add(hsnsac varchar(20),taxable_amt numeric (10,2), 
											sgst_rate numeric (10,2),sgst_amt numeric (10,2),
											cgst_rate numeric (10,2),cgst_amt numeric (10,2));


update min.tr_purch_detl
set taxable_amt = 0,
         sgst_rate = 0 ,
         sgst_amt = 0 ,
         cgst_rate = 0 ,
         cgst_amt = 0 
where taxable_amt is null ;
commit ;	

alter table min.tr_purch add(cgst_amt numeric (10,2),sgst_amt numeric (10,2));
update min.tr_purch 
set cgst_amt = 0 , sgst_amt = 0 where cgst_amt is null ;
commit ;