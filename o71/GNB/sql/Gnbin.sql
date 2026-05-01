alter table df_item add
(mf_ix			number(18,0)	constraint df_item_gnb_f1 
										references df_gnb_mf( mf_ix ),
 model_ix		number(18,0)	constraint df_item_gnb_f2 // column not in use
										references df_gnb_model( model_ix ), 
 location		varchar2(50),
 model			varchar2(50),
 location_2					varchar2(50),
 location_3					varchar2(50),
 location_4					varchar2(50),
 location_5					varchar2(50),
 alt_item_cd		varchar(50)
)
;

create unique index df_item_gnb_U1 on df_item( item_cd )
;

create index ti_itld_gnb_I1 on min.ti_itld(item_ix)
;

create index ti_itld_gnb_I2 on min.ti_itld(itld_dt)
;

alter table min.df_godown add
(godown_cd				char(15),
 location_colno		number(2,0),
 dept_ix 				number(12,0) 	constraint df_godown_f1 
							references min.df_dept( dept_ix ) 
);