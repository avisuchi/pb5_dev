drop table min.df_pcard;

create table min.df_pcard
( min_uid    	varchar(50)        	default current user,
  min_udt    	date          			default current date,
  min_mid    	varchar(50),
  min_stat   	varchar(50),
  pcard_ix     numeric(18,0)  ,
  pcard_type   varchar(15)   ,  
  redmption_rs numeric(10,2)  ,
  redmption_cr numeric(10,2)  ,
  redmption_level numeric(10,2)  ,
  card_cost numeric(10,2)  ,
  disc_per_labour numeric(10,2)  ,
  disc_per_spare numeric(10,2)  ,
  narration	varchar(500),  
  primary key 	(pcard_ix)
)
grant all on min.df_pcard to min_user
;



alter table min.df_gnb_cust add(pcard_ix numeric(18,0)
											references min.df_pcard( pcard_ix )); 

alter table min.df_gnb_cust add(pcard_no varchar(15));
create unique index pcard_u1 on min.df_gnb_cust(pcard_no)
; 
