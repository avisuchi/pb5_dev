alter table min.df_item  add(mine_owner_ac_ix numeric (18,0),
								  mine_owner_rt numeric(10,2)		,	
								  mine_owner_tax_rt numeric(10,2)	,								
								  blast_owner_ac_ix numeric (18,0),
								  blast_owner_rt numeric(10,2)	,
								  blast_owner_tax_rt numeric(10,2)	,
								  bolder_stk_trans_rt numeric(10,2)	,
								  bolder_stk_trans_tax_rt numeric(10,2)		,
								  stk_crush_trans_rt numeric(10,2)	,
								  stk_crush_trans_tax_rt numeric(10,2)	,
								  crush_owner_ac_ix numeric (18,0),
								  crush_owner_rt numeric(10,2)	,
								  crush_owner_tax_rt numeric(10,2),
								  sale_rt	 numeric(10,2)	);

alter table min.df_item add (foreign key ac_ix_fk_mine (mine_owner_ac_ix)	references min.df_ac (ac_ix));
alter table min.df_item add (foreign key ac_ix_fk_blast (blast_owner_ac_ix)	references min.df_ac (ac_ix));
alter table min.df_item add (foreign key ac_ix_fk_crush (crush_owner_ac_ix)	references min.df_ac (ac_ix));

alter table min.tr_cons  add(mine_owner_ac_ix numeric (18,0),
								  mine_owner_rt numeric(10,2) not null		,	
 								  mine_owner_amt numeric(10,2) not null		,	
								  mine_owner_tax_rt numeric(10,2) not null		,		
									mine_owner_tax_amt numeric(10,2) not null		,								
								  blast_owner_ac_ix numeric (18,0),
								  blast_owner_rt numeric(10,2) not null		,	
									 blast_owner_amt numeric(10,2) not null		,	
								  blast_owner_tax_rt numeric(10,2) not null		,	
 										blast_owner_tax_amt numeric(10,2) not null		,	
								  bolder_stk_trans_rt numeric(10,2) not null		,	
								 bolder_stk_trans_amt numeric(10,2) not null		,	
								  bolder_stk_trans_tax_rt numeric(10,2) not null		,
									bolder_stk_trans_tax_amt numeric(10,2)	 not null	,
								  stk_crush_trans_rt numeric(10,2) not null		,	
								  stk_crush_trans_amt numeric(10,2) not null		,	
								  stk_crush_trans_tax_rt numeric(10,2) not null		,	
									 stk_crush_trans_tax_amt numeric(10,2) not null		,	
								  crush_owner_ac_ix numeric (18,0),
								  crush_owner_rt numeric(10,2) not null		,	
								  crush_owner_amt numeric(10,2) not null		,	
								  crush_owner_tax_rt numeric(10,2)  not null,
									crush_owner_tax_amt numeric(10,2)  not null,
								  item_tax_rt	 numeric(10,2) not null,
									 item_tax_amt	 numeric(10,2) not null	);

alter table min.tr_cons add (foreign key ac_ix_fk_mine (mine_owner_ac_ix)	references min.df_ac (ac_ix));
alter table min.tr_cons add (foreign key ac_ix_fk_blast (blast_owner_ac_ix)	references min.df_ac (ac_ix));
alter table min.tr_cons add (foreign key ac_ix_fk_crush (crush_owner_ac_ix)	references min.df_ac (ac_ix));


alter table min.tr_cons  add(bolder_stk_trans_ac_ix numeric (18,0),
										stk_crush_trans_ac_ix numeric (18,0));
alter table min.tr_cons add (foreign key ac_ix_fk_bolder_stk_ (bolder_stk_trans_ac_ix)	references min.df_ac (ac_ix));
alter table min.tr_cons add (foreign key ac_ix_fk_stk_crush (stk_crush_trans_ac_ix)	references min.df_ac (ac_ix));


alter table min.tr_cons  add(sale_trans_ac_ix numeric (18,0),
									  sale_trans_rt numeric(10,2) 		,	
								   sale_trans_amt numeric(10,2)		,	
								   sale_trans_tax_rt numeric(10,2)  ,
									sale_trans_tax_amt numeric(10,2)  );

alter table min.tr_cons add (foreign key ac_ix_fk_sale_tran (sale_trans_ac_ix)	references min.df_ac (ac_ix));

update  min.tr_cons 
set  sale_trans_rt = 0	,	
								   sale_trans_amt = 0		,	
								   sale_trans_tax_rt = 0  ,
									sale_trans_tax_amt = 0
where sale_trans_amt is null ;
commit ;

alter table min.tr_sale_detl  add(cons_ix numeric (18,0));
alter table min.tr_sale_detl add (foreign key fk_cons (cons_ix)	references min.tr_cons (cons_ix));

alter table min.tr_fa_detl add (vehicle_ix numeric (18,0));
alter table min.tr_fa_detl add (foreign key veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix));



