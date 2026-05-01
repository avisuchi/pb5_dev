alter table min.tr_inv add (igst_rt numeric (12,2),
									 igst_amt numeric (12,2),
									 cgst_rt numeric (12,2),
									 cgst_amt numeric (12,2),
									 sgst_rt numeric (12,2),
									 sgst_amt numeric (12,2));

alter table min.df_template add (igst_rt numeric (12,2),cgst_rt numeric (12,2),sgst_rt numeric (12,2));


update min.tr_inv
set igst_amt = 0,cgst_amt = 0,sgst_amt = 0,igst_rt = 0,cgst_rt = 0,sgst_rt = 0
where igst_amt is null ;
commit ;

update min.df_template
set igst_rt = 0,cgst_rt = 0,sgst_rt = 0
where igst_rt is null ;
commit ;

