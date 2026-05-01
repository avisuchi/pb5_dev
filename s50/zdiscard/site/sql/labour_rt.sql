

drop table	min.df_contr_rt		;

create table	min.df_contr_rt						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	contr_rt_ix			numeric(18,0)	not null								,
	contractor_ix		numeric(18,0)											,
	location_ix			numeric(18,0)											,
	act_ix				numeric(18,0)											,
	lab_type				varchar(3)												,
	rate_basis			varchar(3)												,
	rate					numeric(12,2)											,
	ot_rate				numeric(12,2)											,
	remarks				varchar(200)											,	
	primary key (contr_rt_ix)			
);

grant all on min.df_contr_rt	to min_user		;	


drop table	min.tr_daily_lab_wkg		;

create table	min.tr_daily_lab_wkg						
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	daily_lab_wkg_ix	numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	doc_date				date														,
	shift					varchar(3)												,
	contractor_ix		numeric(18,0)											,
	location_ix			numeric(18,0)											,
	act_ix				numeric(18,0)											,
	lab_type				varchar(3)												,
	rate_basis			varchar(3)												,
	contr_rt_ix			numeric(18,0)											,
	rate					numeric(12,2)											,
	qty					numeric(12,2)											,
	qty_rate_amt		numeric(12,2)											,
	lab_nos				numeric(6,2)											,
	day_rate_amt		numeric(12,2)											,
	ot_rate				numeric(12,2)											,
	ot_hrs				numeric(12,2)											,
	ot_rate_amt			numeric(12,2)											,
	tot_amt				numeric(12,2)											,
	remarks				varchar(200)											,	
	primary key (daily_lab_wkg_ix)			
);

grant all on min.tr_daily_lab_wkg	to min_user		;	


alter table min.df_contr_rt
    add foreign key cr_contr_ix_fk (contractor_ix)
       references min.df_contractor (contractor_ix)	
			on delete restrict	;	

alter table min.df_contr_rt
    add foreign key cr_loc_ix_fk (location_ix)
       references min.df_location (location_ix)	
			on delete restrict	;	

alter table min.df_contr_rt
    add foreign key cr_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_co_ix_fk (co_ix)
       references min.df_co (co_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_contr_ix_fk (contractor_ix)
       references min.df_contractor (contractor_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_loc_ix_fk (location_ix)
       references min.df_location (location_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_act_ix_fk (act_ix)
       references min.df_act (act_ix)	
			on delete restrict	;	

alter table min.tr_daily_lab_wkg
    add foreign key dlw_contr_rt_ix_fk (contr_rt_ix)
       references min.df_contr_rt (contr_rt_ix)	
			on delete restrict	;	
