//drop table min.tr_floor;
//drop table min.tr_floor_detl;

create table min.tr_floor
(	
	min_uid			varchar(50)		not null		default current user	,
	min_mid			varchar(50)													,
	min_stat			varchar(50)													,
	floor_ix			numeric(18,0)	primary key								,
	floor_ref_no	varchar(20)													,
	floor_dt			date															,
	
	co_ix				numeric(18,0)
						references     min.df_co(co_ix)						,
								
	narration		varchar(200)												,						
	tot_qnty			numeric(18,4)		
);


grant all on	min.tr_floor	to	 min_user;



create table min.tr_floor_detl
(
min_uid			varchar(50)		not null		default current user	,
min_mid			varchar(50)													,
min_stat			varchar(50)													,
floor_detl_ix	numeric(18,0)  primary key								,
floor_ix			numeric(18,0)  not null
					references		min.tr_floor(floor_ix)		      ,
item_ix			numeric(18,0)
					references 		min.df_item(item_ix)					,
item_ty_ix     numeric(18,0)	
					references		min.df_item_ty(item_ty_ix)			,
qnty				numeric(18,4)												,
											
							
slno				numeric(7)													,
narration		varchar(500)
);


grant all on	min.tr_floor_detl	to	 min_user;