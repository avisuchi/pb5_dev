select
	cu.cust_cd,	    
	cu.destination_ix,
	cu.cust_group_ix,
	
	rtrim(ih.inv_no),
   ih.inv_dt,
	ql.qlty_mill_code,	
	cu.ldg_type_no,
	isnull( ql.qlty_size2, 0),
	ql.qlty_gsm,	
	id.qnty,
	ih.inv_dt,
	ih.tax_slno,
	id.lot_no,
	id.fr_bdl_slno,
	id.to_bdl_slno,
	id.no_of_reams,
	tr.transport_title,
	ih.net_amt,
	st.st_decl_form_no,
	
	isnull( ql.qlty_ream_wt, 0)
from
	min.tr_inv_detl id
	left outer join min.tr_indent_detl nd on id.indent_detl_ix = nd.indent_detl_ix
	left outer join min.tr_indent nm on nm.indent_ix = nd.indent_ix,
	min.tr_inv ih
	left outer join min.df_transport tr on tr.transport_ix = ih.transport_ix 
	left outer join min.df_st st on st.st_ix = ih.st_ix,
	min.df_qlty ql,min.df_cust cu
where	
	//cu.destination_ix = :ld_destination_ix  and
   id.inv_ix = ih.inv_ix and
	ih.cust_ix = cu.cust_ix and
	id.qlty_ix = ql.qlty_ix and
   ih.inv_dt >= date('2000-01-01') and  
   ih.inv_dt <= date('2000-02-23') and
	cu.cust_group_ix = 1000000981 and
	cu.cust_type = 'C' 
order by right(cu.cust_cd,1);