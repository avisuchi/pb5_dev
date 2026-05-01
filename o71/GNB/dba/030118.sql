//alter table min.df_gnb_rjob add diesel_stat number(12,2) ;
//alter table min.tr_gnb_w_sublet add (tds_perc number(8,2),tds_amt number(12,2)) ;
//alter table min.tr_gnb_w_sublet add (net_amt number(12,2)) ;

create table min.df_gnb_labr_req_item
( min_uid    number(18,0)  default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  notes      varchar2(500),
  labr_item_ix    number(18,0)  constraint df_gnb_labr_req_item_PK primary key,
  labr_ix			number(18,0) 	not null 
											constraint df_gnb_labr_req_item_F1 
											references min.df_gnb_labr( labr_ix ),  
  item_ix  			number(18,0) 	not null 
											constraint df_gnb_labr_req_item_F2 
											references min.df_item( item_ix ),
  qnty				number(10,2)  ,
  item_type			varchar2(10) not null
)
;
grant all on min.df_gnb_labr_req_item to min_user
;
