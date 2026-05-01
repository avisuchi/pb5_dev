// //  Pathmaker : SQL's for Financial Accounting ( UPDATE )  // //

//	//	Latest Updation On : 11th September 2003		//	//



//////	11th Sep 2003	


//Account Head Monthly Budget Info.

drop table	min.df_ac_budg_hdr		;

create table	min.df_ac_budg_hdr						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	ac_budg_hdr_ix		numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	budg_date			date														,
	ac_type				varchar(1)												,	
	notes					varchar(200)											,	
	primary key (ac_budg_hdr_ix)			
);

grant all on min.df_ac_budg_hdr	to min_user		;	


alter table	min.df_ac_budg		
add	
(	
	ac_budg_hdr_ix		numeric(18,0)											,
	slno					numeric(5,0)											
);		

alter table min.df_ac_budg
	add foreign key ab_master_fk (ac_budg_hdr_ix)	
		references min.df_ac_budg_hdr (ac_budg_hdr_ix)
;


update	min.df_ac_budg, min.df_ac_budg_hdr		
set		min.df_ac_budg.ac_budg_hdr_ix = min.df_ac_budg_hdr.ac_budg_hdr_ix
where		min.df_ac_budg.budg_date = min.df_ac_budg_hdr.budg_date
;

commit	;	
