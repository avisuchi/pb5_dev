drop table min.df_repair ;

CREATE TABLE min.df_repair
(	min_uid 		varchar(50) NOT NULL DEFAULT current user,
	min_mid		varchar(50),
	min_stat		varchar(50),
	repair_ix   numeric(18,0),
	doc_no      varchar(25) ,  
	doc_dt		date        ,
	unit_ix	   numeric(18,0),
   sec      	varchar(15),	
   sub_sec     varchar(15),
   complnt_by  varchar(50),
 	status      char(1)  ,
   compltd_dt  date,
   remarks		varchar(100),
	primary key (repair_ix),
	foreign key (unit_ix) references min.df_unit(unit_ix)
)
;
grant all on min.df_repair to min_user ;

drop table min.df_repair_detl ;

create table min.df_repair_detl
(	repair_ix		numeric(18,0),
	repair_detl_ix	numeric(18,0),
	slno			   numeric(4,0),
	attn_per  	   varchar(50),
	work_done		varchar(500),
	item_used		varchar(500),
	cost  			numeric(8,2),
   remarks     	varchar(250),	
	primary key (repair_detl_ix),
	foreign key (repair_ix) references min.df_repair(repair_ix)
)
;
grant all on min.df_repair_detl to min_user
;