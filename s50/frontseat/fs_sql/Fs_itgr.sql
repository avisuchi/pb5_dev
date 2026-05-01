//drop table min.d$_itgr_range
//;
////drop table di_value_method
////;
////drop table min.ti_ibal
////;
////drop table min.ti_itld_value
////;
//drop table min.df_itgr
//;
//drop table min.df_itgroup_exp
//;
//drop table min.df_itgroup
//;
////drop table min.df_item_godown
////;
//
////create table min.df_item_godown 
//// Item Godown Specific Info (Stock Level's)
////	If two Co's use same physical godown,
////		but wish to maintain individual stock levels,
////		we should maintain different godown_ix's for each co.
////( min_uid      numeric        	default current user,   
////  min_udt      date          	default current date,
////  min_mid      varchar(50),
////  min_stat     varchar(50),
////  item_godown_ix numeric(18,0) constraint min.df_item_godown_PK primary key,  
////  item_ix		numeric(18,0)  	constraint min.df_item_godown_F1
////										references min.df_item( item_ix ),
////  godown_ix		numeric(18,0)  	constraint min.df_item_godown_F2
////										references min.df_godown( godown_ix ),
////  notes        varchar(500),
////  max_st_level	numeric(18,3),
////  min_st_level	numeric(18,3),
////  rod_level	numeric(18,3),
////  eco_ord_qnty	numeric(18,3)
////)
////;
////create unique index min.df_item_godown_I1 on min.df_item_godown( item_ix, godown_ix )
////;
////grant all on min.df_item_godown to min_user
////;

create table min.df_itgroup
( min_uid   varchar(50)	   default current user,
  min_udt   date          	DEFAULT current date,
  min_mid   varchar(50),
  min_stat  varchar(50),
  itgroup_ix  				numeric(18,0) primary key,
  itgroup_cd  				char(15) ,
  itgroup_title			varchar(50) not null,
  par_itgroup_ix     	numeric(18,0) 
                        references min.df_itgroup( itgroup_ix ),
  root_itgroup_ix     	numeric(18,0),
  print_pos					numeric(5,0),
  cum_title					varchar(500),
  notes						varchar(500),
  itgroup_type 			varchar(50),
  incl_remaining 			char(1),
  incl_remaining_key		varchar(50)		
)
;
create unique index df_itgroup_incl_remaining_I1 on min.df_itgroup( incl_remaining_key )
;
// - trigger defined on this table, syntax in minin_2_fun.sql (current name)
// - this index is required by function f_remainder_itgroup 
//	  		(which is called by function f_itgroup)
grant all on min.df_itgroup to min_user
;

create table min.df_itgroup_exp
// this is a generated table,
// currently gen. by w_df_itgroup_1 on exit
( itgroup_title			varchar(50),
  level_no					numeric(2,0),
  print_pos					numeric(5,0),
  incl_remaining 			char(1),	
  root_itgroup_ix     	numeric(18,0), //level0
  level1_ix     			numeric(18,0),
  level2_ix     			numeric(18,0),
  level3_ix     			numeric(18,0),
  level4_ix     			numeric(18,0),
  level5_ix     			numeric(18,0),
  itgroup_ix     			numeric(18,0)   primary key //level6
)
;
grant all on min.df_itgroup_exp to min_user
;


create table min.df_itgr
// this is a child table
//	it could be a child to either of two tables: df_itgroup / df_item
//
( itgr_ix	numeric(18,0)  primary key,
  slno		numeric(18,0), 
  root_itgroup_ix numeric(18,0) not null,  
  itgroup_ix	numeric(18,0) not null 
					references min.df_itgroup( itgroup_ix ),  
  item_ix	numeric(18,0) not null 
				references min.df_item( item_ix ),  
  notes		varchar(500)
)
;
create unique index df_itgr_I1 on min.df_itgr( item_ix, root_itgroup_ix )
// this index is required by function f_itgroup_exp
// the unique constraint is to avoid duplicacy of items within a root group
;
grant all on min.df_itgr to min_user
;

// No foreign keys used here, so as to keep this a non-critical table


////create table min.ti_itld_value
////( itld_value_ix	numeric(18,0) constraint ti_itld_value_PK primary key, 
////  itld_ix			numeric(18,0), 
////  match_itld_ix	numeric(18,0),
////  method				char(1), 
////  return_flg		char(1), 
////  qnty				numeric(18,4), 
////  rate				numeric(12,2), 
////  value				numeric(12,2)	
////)
////;
////create index ti_itld_value_I1 on min.ti_itld_value(itld_ix)
////;
////grant all on min.ti_itld_value to min_user
////;
////
////create table min.ti_ibal
////(	ibal_ix			numeric(18,0) constraint ti_ibal_PK primary key, 
////	ibal_dt			date,
////	co_ix				numeric(18,0),
////	godown_ix		numeric(18,0),
////	item_ix			numeric(18,0),
////	value_method	char(1), 
////	qnty				numeric(18,4),
////	rate				numeric(12,2),
////	value				numeric(12,2)
////)
////;
////create index ti_ibal_I1 on min.ti_ibal(item_ix, godown_ix, co_ix, value_method, ibal_dt desc)
////;
////grant all on min.ti_ibal to min_user
////;
////
////
////create table di_value_method
////(	value_method_ix	numeric(18,0) constraint di_value_method_PK primary key,
////	method_id			char(1),
////	method_title		varchar(50)
////)
////;
////grant all on di_value_method to min_user
////;
////
////delete from di_value_method;
////insert into di_value_method values( seq_site.nextval, 'W', 'Weighted Average');
////insert into di_value_method values( seq_site.nextval, 'F', 'FIFO');
////insert into di_value_method values( seq_site.nextval, 'L', 'LIFO');
////commit;
////
create table min.d$_itgr_range
(	session_id			numeric(18,0),
	itgroup_ix			numeric(18,0),
	item_ix				numeric(18,0),
	unique_val			varchar(60)
)
;
grant all on min.d$_itgr_range to min_user
;


