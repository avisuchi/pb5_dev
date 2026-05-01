drop table	min.df_project	;

create table min.df_project
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	project_ix       	numeric(18,0)	not null								,
	project_cd       	varchar(15) 											,
	project_title		varchar(100)	not null								,
	project_addr		varchar(500)											,
	total_area			varchar(50) 											,
	total_far			varchar(50) 											,
	santion_area		varchar(50) 											,
	
	primary key (project_ix)
);

grant all on min.df_project to min_user ;

drop table	min.df_project_detl	;

create table min.df_project_detl
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	project_ix       	numeric(18,0)	not null								,
	project_detl_ix   numeric(18,0)	not null								,

	block		       	varchar(15) 											,
	floor		       	varchar(15) 											,
	flat					varchar(15) 											,
	area_builtup		numeric(10,3)											,
	area_super_builtup numeric(10,3)											,
   open_carpark		numeric(10,2) 	not null											, 
   coverd_carpark		numeric(10,2)	not null											,
	direction			varchar(50)												,
	primary key (project_detl_ix)
);

grant all on min.df_project_detl to min_user ;

alter table	 min.df_project_detl		
	add foreign key project_ix (project_ix)	
		references min.df_project (project_ix)			
			on delete restrict	;



drop table	min.tr_application	;

create table min.tr_application
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	application_ix   	numeric(18,0)	not null								,
	project_ix       	numeric(18,0)	not null								,
	project_detl_ix  	numeric(18,0)	not null								,
	ref_no	       	varchar(25) 											,
	book_dt				date														,
	party_title			varchar(100)	not null								,
	fath_hub_name	   varchar(100)	not null								,
	join_party_title	varchar(100)	not null								,
	occupation			varchar(50)												,
	pan_no				varchar(50) 											,
	per_addr				varchar(500) 											,
	cor_addr				varchar(500) 											,
	phone_off			varchar(50) 											,
	phone_cell			varchar(50) 											,
	email					varchar(100) 											,
	pan_card_att		char(1)													,
	addr_prof_att		char(1)													,
	rate_sqft			numeric(12,2)											,
	car_park_rt			numeric(12,2)											,
	flat_value			numeric(12,2)											,
	car_park_value		numeric(12,2)											,
	maint_deposit		numeric(12,2)											,
	kmc_deposit			numeric(12,2)											,
	elec_deposit		numeric(12,2)											,
	elec_chrg			numeric(12,2)											,
	legal_fees			numeric(12,2)											,
	asso_fees			numeric(12,2)											,
	genset_chrg			numeric(12,2)											,
	doc_chrg				numeric(12,2)											,
	mutation_chrg		numeric(12,2)											,	
	extra_work			numeric(12,2)											,
	maint_dues			numeric(12,2)											,
	kmc_tax_dues		numeric(12,2)											,
	other					numeric(12,2)											,
	total					numeric(12,2)											,
	finance				char(1)													,
	finance_detail		varchar(250)											,	
	ac_ix       		numeric(18,0)	not null								,
	co_ix       		numeric(18,0)	not null								,				
	primary key (application_ix)
);

alter table	 min.tr_application		
	add foreign key ac_ix (ac_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table	 min.tr_application		
	add foreign key project_ix (project_ix)	
		references min.df_project (project_ix)			
			on delete restrict	;

alter table	 min.tr_application		
	add foreign key co_ix (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;


grant all on min.tr_application to min_user ;

drop table	min.df_installment	;

create table min.df_installment
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	installment_ix   	numeric(18,0)	not null						,
	project_ix       	numeric(18,0)	not null						,
	primary key (installment_ix)
);

grant all on min.df_installment to min_user ;


alter table	 min.df_installment		
	add foreign key project_ix (project_ix)	
		references min.df_project (project_ix)			
			on delete restrict	;

drop table	min.df_installment_detl	;

create table min.df_installment_detl
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	installment_ix       	numeric(18,0)	not null						,
	installment_detl_ix   numeric(18,0)	not null							,
	installment_no   	numeric(10,0)	not null								,
	installment_desc	varchar(250) 											,
	installment_perc 	numeric(10,2)	not null								,
	primary key (installment_detl_ix)
);

grant all on min.df_installment_detl to min_user ;

alter table	 min.df_installment_detl		
	add foreign key installment_ix (installment_ix)	
		references min.df_installment (installment_ix)			
			on delete restrict	;




drop table	min.tr_schedule	;

create table min.tr_schedule
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	schedule_ix 	  	numeric(18,0)	not null								,
	application_ix   	numeric(18,0)	not null								,
	total_flat_value	numeric(12,2)	not null								,
	ref_no	       	varchar(25) 											,
	book_dt				date														,
	party_title			varchar(100)	not null								,
	project_detl_ix  	numeric(18,0)	not null								,
	installment_ix 	numeric(18,0)	not null								,
	primary key (schedule_ix)	
);

grant all on min.tr_schedule to min_user ;

alter table	 min.tr_schedule		
	add foreign key application_ix (application_ix)	
		references min.tr_application (application_ix)			
			on delete restrict	;


alter table	 min.tr_schedule		
	add foreign key project_detl_ix (project_detl_ix)	
		references min.df_project_detl (project_detl_ix)			
			on delete restrict	;

alter table	 min.tr_schedule		
	add foreign key installment_ix (installment_ix)	
		references min.df_installment (installment_ix)			
			on delete restrict	;

create unique index tr_sch_i1 on min.tr_schedule(application_ix);

drop table	min.tr_schedule_detl	;

create table min.tr_schedule_detl
(
 	schedule_ix       	numeric(18,0)	not null						,
	schedule_detl_ix   numeric(18,0)	not null							,
	schedule_no   	numeric(10,0)	not null								,
	schedule_desc	varchar(250) 											,
	schedule_perc 	numeric(10,2)	not null								,
	schedule_amt 	numeric(10,2)	not null								,
	schedule_due_dt	date								,
	primary key (schedule_detl_ix)
);

grant all on min.tr_schedule_detl to min_user ;

alter table	 min.tr_schedule_detl		
	add foreign key schedule_ix (schedule_ix)	
		references min.tr_schedule (schedule_ix)			
			on delete restrict	;



alter table min.tr_fa_detl add(schedule_detl_ix numeric(18,0));
alter table	 min.tr_fa_detl		
	add foreign key schedule_detl_ix (schedule_detl_ix)	
		references min.tr_schedule_detl (schedule_detl_ix)			
			on delete restrict	;

alter table min.tr_application add(agent_ix numeric(18,0));
alter table	 min.tr_application		
	add foreign key agent_ix (agent_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table min.tr_application add(agent_perc numeric(10,2));
alter table min.tr_application add(agent_amt numeric(10,2));
alter table min.tr_application add(cancel_dt date);

alter table min.tr_application add(nom_ix numeric(18,0));
alter table	 min.tr_application		
	add foreign key nom_ix (nom_ix)	
		references min.df_ac (ac_ix)			
			on delete restrict	;

alter table min.tr_application add(opcar_park_rt		numeric(12,2),
												opcar_park_value		numeric(12,2) );

alter table min.tr_application add(nom_rt		numeric(12,2),
												nom_value		numeric(12,2) );

alter table min.df_installment add(inst_ref_no		varchar(50),
											  inst_dt			date );

