alter table min.tr_chal_inv add(due_days numeric(7,0));
alter table min.df_ac add(cr_limit numeric(10,2));

//drop table	min.df_cust_group		;

create table	min.df_cust_group							
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	cust_group_ix			numeric(18,0)	not null								,
	cust_group_cd			varchar(20)												,
	cust_group_title		varchar(100)											,
	notes					varchar(200)											,	
	primary key (cust_group_ix)			
);

grant all on min.df_cust_group	to min_user		;	


alter table	min.df_ac		
add	
(	
	cust_group_ix			numeric(18,0)	
);


alter table	 min.df_ac
	add foreign key cust_gr_fk (cust_group_ix)	
		references min.df_cust_group (cust_group_ix)			
			on delete restrict	;

CREATE UNIQUE INDEX "df_cust_group unique (cust_group_cd)"
        ON min.df_cust_group
        ("cust_group_cd" );

alter table min.tr_chal_inv add(ex_inv_no varchar(20),
                                ex_inv_dt date,
                                mill_inv_no  varchar(20),
                                mill_inv_dt date,
                                mill_chal_no varchar(20),
                                mill_chal_dt date,
                                mill_con_no varchar(20),
                                mill_con_dt date);