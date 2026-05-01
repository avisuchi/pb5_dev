drop table min.df_fronts ;
create table min.df_fronts 
( 	min_uid				varchar(50)		not null	default current user	,
	min_udt				datetime		not null		,
	min_mid				varchar(50)												,
	min_stat				varchar(50)			,
fronts_cd varchar(50)	not null	,
 fronts_title varchar(100)	not null	,
 width_1 numeric(10,2)	not null		,
 width_2 numeric(10,2)	not null		,
 depth  numeric(10,2)	not null		,
height numeric(10,2)	not null		,
fronts_ix numeric(18,0)	not null		,
primary key (fronts_ix));	
grant all on min.df_fronts to min_user ;
