//drop TABLE min.df_ac_rate ;
CREATE TABLE min.df_ac_rate 
(min_uid varchar(50)   default current user,
 min_mid    varchar(50),
 min_stat   varchar(50),
 ac_rate_ix numeric(18,0) primary key, 
 ac_ix numeric(18,0) not null references min.df_ac( ac_ix ), 
 rate_type varchar(15) ,
 rate numeric(8,4) NOT NULL ,
 notes varchar(500) ,
 
 ) ;

create unique index df_ac_rate_I1 on min.df_ac_rate( ac_ix );
grant all on min.df_ac_rate to min_user;

