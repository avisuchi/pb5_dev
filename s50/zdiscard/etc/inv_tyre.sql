drop table min.tr_tyre_inv_detl
;
drop table min.tr_tyre_inv
;
drop table min.df_cust
;
drop table min.df_tyre_model
;
drop TABLE min.df_co
;

CREATE TABLE min.df_co
(	min_uid 		varchar(50) NOT NULL DEFAULT current user,
   min_mid 		varchar(50) ,
   min_stat 	varchar(50) ,
   co_ix 		numeric(18,0) NOT NULL,
   co_cd 		varchar(15) ,
   co_title 	varchar(50) NOT NULL,
   address 		varchar(200) ,
   notes 		varchar(500) ,
   itax 			varchar(50) ,
   stax 			varchar(200) ,
   primary key ( co_ix ) 
);
 
CREATE UNIQUE INDEX df_co_unq_cd ON min.df_co (co_cd )
;
CREATE UNIQUE INDEX df_co_unq_title ON min.df_co(co_title )
;
grant all on min.df_co to min_user
;
 
create table min.df_cust
(	min_uid 		varchar(50) NOT NULL DEFAULT current user,
	min_mid		varchar(50),
	min_stat		varchar(50),
	
	cust_ix		numeric(18,0),
	cust_cd		varchar(20),
	cust_title	varchar(50),
	cust_add		varchar(200),
	
	primary key (cust_ix)
)
;

grant all on min.df_cust to min_user
;

create table min.df_tyre_model
(	min_uid 		varchar(50) NOT NULL DEFAULT current user,
	min_mid		varchar(50),
	min_stat		varchar(50),
	
	tyre_model_ix		numeric(18,0),
	tyre_model_cd		varchar(10),
	tyre_model_title	varchar(50),
	tyre_model_desc	varchar(100),
	
	primary key (tyre_model_ix)
)
;

grant all on min.df_tyre_model to min_user
;

create table min.tr_tyre_inv
(	min_uid 				varchar(50) NOT NULL DEFAULT current user,
	min_mid				varchar(50),
	min_stat				varchar(50),
	
	tyre_inv_ix			numeric(18,0),
	co_ix					numeric(18,0),
	cust_ix				numeric(18,0),
	inv_no				varchar(50) not null,
	inv_dt				date not null,
	
	primary key (tyre_inv_ix),
	foreign key (cust_ix) references min.df_cust(cust_ix),
	foreign key (co_ix) references min.df_co(co_ix)
)
;

grant all on min.tr_tyre_inv to min_user
;

create table min.tr_tyre_inv_detl
(	tyre_inv_ix			numeric(18,0),
	tyre_inv_detl_ix	numeric(18,0),

	slno					numeric(5),
	tyre_model_ix		numeric(18,0),
	tyre_no				varchar(10),
	tyre_month			varchar(10),
	
	primary key (tyre_inv_detl_ix),
	foreign key (tyre_inv_ix) references min.tr_tyre_inv(tyre_inv_ix),
	foreign key (tyre_model_ix) references min.df_tyre_model(tyre_model_ix)
)
;

grant all on min.tr_tyre_inv_detl to min_user
;