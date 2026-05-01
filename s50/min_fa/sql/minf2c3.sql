

drop table min.df_stax ;
					
create table 	min.df_stax				
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	stax_ix			numeric(18,0)	not null								,
	stax_cd			varchar(15)												,
	stax_title		varchar(50)												,
	stax_rate		numeric(5,2)	not null								,
	surch_rate		numeric(5,2)											,
	stax_categ		varchar(20)												,
	stax_form_no	varchar(20)												,
	col_no			numeric(3,0)											,													
	notes				varchar(500)											,
	primary key (stax_ix)		
);

grant all on min.df_stax to min_user ;



drop table min.tr_sale_reg_item ;

drop table min.tr_sale_reg ;

drop table min.df_slrg ;

					
create table 	min.df_slrg			
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	slrg_ix			numeric(18,0)	not null								,
	slrg_cd			varchar(15)												,
	slrg_title		varchar(50)												,
	pb_ix				numeric(18,0)	not null								,
	col_1_title		varchar(20)												,
	col_1_ac_ix		numeric(18,0)											,
	col_1_stax_ix	numeric(18,0)											,
	col_1_drcr		varchar(3)												,
	col_2_title		varchar(20)												,
	col_2_ac_ix		numeric(18,0)											,
	col_2_stax_ix	numeric(18,0)											,
	col_2_drcr		varchar(3)												,
	col_3_title		varchar(20)												,
	col_3_ac_ix		numeric(18,0)											,
	col_3_stax_ix	numeric(18,0)											,
	col_3_drcr		varchar(3)												,
	col_4_title		varchar(20)												,
	col_4_ac_ix		numeric(18,0)											,
	col_4_stax_ix	numeric(18,0)											,
	col_4_drcr		varchar(3)												,
	col_5_title		varchar(20)												,
	col_5_ac_ix		numeric(18,0)											,
	col_5_stax_ix	numeric(18,0)											,
	col_5_drcr		varchar(3)												,
	col_6_title		varchar(20)												,
	col_6_ac_ix		numeric(18,0)											,
	col_6_stax_ix	numeric(18,0)											,
	col_6_drcr		varchar(3)												,
	col_7_title		varchar(20)												,
	col_7_ac_ix		numeric(18,0)											,
	col_7_stax_ix	numeric(18,0)											,
	col_7_drcr		varchar(3)												,
	col_8_title		varchar(20)												,
	col_8_ac_ix		numeric(18,0)											,
	col_8_stax_ix	numeric(18,0)											,
	col_8_drcr		varchar(3)												,
	col_9_title		varchar(20)												,
	col_9_ac_ix		numeric(18,0)											,
	col_9_stax_ix	numeric(18,0)											,
	col_9_drcr		varchar(3)												,
	notes				varchar(500)											,
	primary key (slrg_ix)		
);

create table 	min.tr_sale_reg				
(
	min_uid			varchar(50)		not null	default current user	,
	min_mid			varchar(50)											  	,
	min_stat			varchar(50)											  	,
 	sale_reg_ix		numeric(18,0)	not null								,
	slrg_ix			numeric(18,0)											,
	co_ix				numeric(18,0)											,
	cust_ix			numeric(18,0)											,
	docno				varchar(20)												,
	docdt				date														,
	stax_ix			numeric(18,0)											,
	stax_rate		numeric(5,2)											,
	surch_rate		numeric(5,2)											,
	godown_ix		numeric(18,0)											,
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
	ro_amt			numeric(12,2)											,
	net_amt			numeric(12,2)											,
	pb_ix				numeric(18,0)											,
	fa_ix				numeric(18,0)											,
	adj_id			numeric(18,0)											,
	particular		varchar(500)											,
	notes				varchar(500)											,
	primary key (sale_reg_ix)		
);

create table 	min.tr_sale_reg_item					
(
	sale_reg_item_ix	numeric(18,0)	not null								,
	sale_reg_ix			numeric(18,0)											,
	slno					numeric(5,0)											,
	item_ix				numeric(18,0)											,
	item_rate			numeric(10,2)											,
	item_qnty			numeric(10,3)											,
	item_amt				numeric(12,2)											,	
	narration			varchar(500)											,				
	notes					varchar(500)											,
	itld_ix				numeric(18,0) 											,
	primary key (sale_reg_item_ix)		
);


grant all on min.df_slrg to min_user ;

grant all on min.tr_sale_reg to min_user ;

grant all on min.tr_sale_reg_item to min_user ;


//Definition of Sale Register

alter table	 min.df_slrg		
	add foreign key slrg_pb_ix_fk (pb_ix)	
		references min.df_pb (pb_ix)			
			on delete restrict	;


//Sale Register

alter table	 min.tr_sale_reg			
	add foreign key sr_slrg_ix_fk (slrg_ix)	
		references min.df_slrg (slrg_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg			
	add foreign key sr_co_ix_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg			
	add foreign key sr_cust_ix_fk (cust_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg			
	add foreign key sr_pb_ix_fk (pb_ix)	
		references min.df_pb (pb_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg		
	add foreign key sr_gd_ix_fk (godown_ix)	
		references min.df_godown (godown_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg		
	add foreign key sr_stax_ix_fk (stax_ix)	
		references min.df_stax (stax_ix)			
			on delete restrict	;


//Sale Register Item			

alter table	 min.tr_sale_reg_item		
	add foreign key sr_si_ix_fk (sale_reg_ix)	
		references min.tr_sale_reg (sale_reg_ix)			
			on delete restrict	;

alter table	 min.tr_sale_reg_item		
	add foreign key sr_item_ix_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;




drop table min.tr_bill_item ;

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
	stax_ix			numeric(18,0)											,
	stax_rate		numeric(5,2)											,
	surch_rate		numeric(5,2)											,
	ro_amt			numeric(12,2)											,
	net_amt			numeric(12,2)											,
	godown_ix		numeric(18,0)											,
	slrg_ix			numeric(18,0)											,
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
	particular		varchar(500)											,
	notes				varchar(500)											,
	primary key (bill_ix)		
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


//Bill Item			

alter table	 min.tr_bill_item		
	add foreign key bill_bi_ix_fk (bill_ix)	
		references min.tr_bill (bill_ix)			
			on delete restrict	;

alter table	 min.tr_bill_item		
	add foreign key bill_item_ix_fk (item_ix)	
		references min.df_item (item_ix)			
			on delete restrict	;



drop view	min.vdf_slrg	;


create view 	min.vdf_slrg
(	
	slrg_ix, pb_ix, col_title, col_ac_ix, col_stax_ix, col_drcr, col_no	
)	
as		
select 	slrg_ix, pb_ix, col_1_title , col_1_ac_ix, col_1_stax_ix, col_1_drcr, 1 	
from 		min.df_slrg	

union all	

select 	slrg_ix, pb_ix, col_2_title, col_2_ac_ix, col_2_stax_ix, col_2_drcr, 2 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_3_title, col_3_ac_ix, col_3_stax_ix, col_3_drcr, 3 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_4_title, col_4_ac_ix, col_4_stax_ix, col_4_drcr, 4	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_5_title, col_5_ac_ix, col_5_stax_ix, col_5_drcr, 5 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_6_title, col_6_ac_ix, col_6_stax_ix, col_6_drcr, 6 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_7_title, col_7_ac_ix, col_7_stax_ix, col_7_drcr, 7 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_8_title, col_8_ac_ix, col_8_stax_ix, col_8_drcr, 8 	
from 		min.df_slrg	

union all

select 	slrg_ix, pb_ix, col_9_title, col_9_ac_ix, col_9_stax_ix, col_9_drcr, 9 	
from 		min.df_slrg	

;


grant all on min.vdf_slrg to min_user	;	
