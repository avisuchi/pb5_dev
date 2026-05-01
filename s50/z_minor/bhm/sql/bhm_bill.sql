drop table min.tr_bill_item ;

drop table min.tr_bill_detl ;

drop table min.tr_bill ;


create table 	min.tr_bill					
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	bill_ix			numeric(18,0)	not null								,
	co_ix				numeric(18,0)											,
	cust_ix			numeric(18,0)											,
	docno				varchar(20)												,
	docdt				date														,
	ord_no			varchar(20)												,
	ord_dt			date														,
	chal_no			varchar(20)												,
	chal_dt			date														,
	gross_amt		numeric(12,2)											,
	addl_amt			numeric(12,2)											,
	stax_ix			numeric(18,0)											,
	stax_rate		numeric(5,2)											,
	stax_amt			numeric(12,2)											,
	surch_rate		numeric(5,2)											,
	surch_amt		numeric(12,2)											,
	ro_amt			numeric(12,2)											,
	net_amt			numeric(12,2)											,
	godown_ix		numeric(18,0)											,
	slrg_ix			numeric(18,0)											,
	narr_1			varchar(500)											,
	narr_2			varchar(500)											,
	particular		varchar(500)											,
	notes				varchar(500)											,	
	col_1_ac_ix		numeric(18,0)											,
	col_1_amt		numeric(12,2)											,
	col_2_ac_ix		numeric(18,0)											,
	col_2_amt		numeric(12,2)											,
	col_3_ac_ix		numeric(18,0)											,
	col_3_amt		numeric(12,2)											,
	col_4_ac_ix		numeric(18,0)											,
	col_4_amt		numeric(12,2)											,
	col_5_ac_ix		numeric(18,0)											,
	col_5_amt		numeric(12,2)											,
	col_6_ac_ix		numeric(18,0)											,
	col_6_amt		numeric(12,2)											,
	col_7_ac_ix		numeric(18,0)											,
	col_7_amt		numeric(12,2)											,
	col_8_ac_ix		numeric(18,0)											,
	col_8_amt		numeric(12,2)											,
	col_9_ac_ix		numeric(18,0)											,
	col_9_amt		numeric(12,2)											,
	pb_ix				numeric(18,0)											,
	fa_ix				numeric(18,0)											,
	adj_id			numeric(18,0)											,
	primary key (bill_ix)		
);

create table 	min.tr_bill_detl			
(
	bill_detl_ix	numeric(18,0)	not null								,
	bill_ix			numeric(18,0)											,
	slno				numeric(5,0)											,
	item_pcs			numeric(5,0)											,
	item_uom			varchar(20)												,
	item_desc		varchar(200)											,
	item_rate		numeric(10,2)											,
	item_qnty		numeric(10,3)											,
	item_amt			numeric(12,2)											,	
	item_narr		varchar(500)											,				
	notes				varchar(500)											,
	primary key (bill_detl_ix)		
);

create table 	min.tr_bill_item					
(
	bill_item_ix	numeric(18,0)	not null								,
	bill_ix			numeric(18,0)											,
	slno				numeric(5,0)											,
	item_ix			numeric(18,0)											,
	item_rate		numeric(10,2)											,
	item_qnty		numeric(10,3)											,
	item_amt			numeric(12,2)											,	
	narration		varchar(500)											,				
	notes				varchar(500)											,
	itld_ix			numeric(18,0) 											,
	primary key (bill_item_ix)		
);


grant all on min.tr_bill to min_user ;

grant all on min.tr_bill_detl to min_user ;

grant all on min.tr_bill_item to min_user ;


//Bill Header

alter table	 min.tr_bill			
	add foreign key bill_co_ix_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_bill		
	add foreign key bill_cust_ix_fk (cust_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table	 min.tr_bill		
	add foreign key bill_gd_ix_fk (godown_ix)	
		references min.df_godown (godown_ix)			
			on delete restrict	;

alter table	 min.tr_bill		
	add foreign key bill_slrg_ix_fk (slrg_ix)	
		references min.df_slrg (slrg_ix)			
			on delete restrict	;

alter table	 min.tr_bill		
	add foreign key bill_stax_ix_fk (stax_ix)	
		references min.df_stax (stax_ix)			
			on delete restrict	;


//Bill Detail	

alter table	 min.tr_bill_detl		
	add foreign key bill_bd_ix_fk (bill_ix)	
		references min.tr_bill (bill_ix)			
			on delete restrict	;
	

//Bill Item			

alter table	 min.tr_bill_item		
	add foreign key bill_bi_ix_fk (bill_ix)	
		references min.tr_bill (bill_ix)			
			on delete restrict	;

alter table	 min.tr_bill_item		
	add foreign key bill_item_ix_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;
