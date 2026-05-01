drop table min.df_zone ;

create table min.df_zone
(min_uid varchar(50) NOT NULL DEFAULT current user,
 min_mid varchar(50)  , 
 min_stat varchar(50)  ,
 zone_ix numeric(18,0) not null,	
 zone varchar (50) not null,
 fr_dt date,
 to_dt date,
 rt_ptg numeric (8,2),
 notes varchar (250),
 primary key (zone_ix)
);

grant all on min.df_zone to min_user ;


alter table min.df_zone modify rt_ptg numeric (8,4) ;
