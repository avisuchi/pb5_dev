//select list(distinct(ldg_type_no )), min.df_cust_group.cust_group_title
//from min.df_cust,
//	  min.df_cust_group
//where min.df_cust.cust_group_ix = min.df_cust_group.cust_group_ix
//group by min.df_cust_group.cust_group_title ;

select destination_ix from min.df_cust
where cust_type = 'C' and ldg_type_no = 1 ;