

alter table	minsys.min_const		
add	
(	
	co_ix			numeric(18,0)	
);


alter table	minsys.min_const		
modify	const_value				varchar(500)	
;


alter table 	min.df_acyear					
add	
(
	acyr_closed_yn		varchar(3)															
);

update min.df_acyear
set acyr_closed_yn = 'N' ;
commit ;


alter table	min.df_co		
add	
(	
	itax					varchar(50) 											,
	stax 					varchar(200)											,
	co_group_ix			numeric(18,0)	
);


alter table	 min.df_co	
	add foreign key co_gr_fk (co_group_ix)	
		references min.df_co_group (co_group_ix)			
			on delete restrict	;

CREATE UNIQUE INDEX "co_grp_cd"
        ON "min"."df_co_group"
        ("co_group_cd" );
 
 
CREATE UNIQUE INDEX "co_grp_title"
        ON "min"."df_co_group"
        ("co_group_title" );
