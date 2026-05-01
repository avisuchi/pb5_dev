

drop table	min.df_co_group		;

create table	min.df_co_group						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	co_group_ix			numeric(18,0)	not null								,
	co_group_cd			varchar(20)												,
	co_group_title		varchar(100)											,
	notes					varchar(200)											,	
	primary key (co_group_ix)			
);

grant all on min.df_co_group	to min_user		;	


alter table	min.df_co		
add	
(	
	co_group_ix			numeric(18,0)	
);


alter table	 min.df_co	
	add foreign key co_gr_fk (co_group_ix)	
		references min.df_co_group (co_group_ix)			
			on delete restrict	;
