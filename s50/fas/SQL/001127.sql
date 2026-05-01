DROP VIEW min.vdf_acgroup_all_level ;

drop table min.tmp_trial;

DROP VIEW min.vdf_acgroup_exp ;

DROP VIEW min.vd$_acgr_range ;
 
DROP TABLE "min"."d$_acgr_range" ;

drop table min.df_ac_categ	;


create table min.df_ac_categ
(
    min_uid             varchar(50)    not null	default current user	,
    min_mid             varchar(50)    										,
    min_stat            varchar(50)                   					,
    ac_categ_ix         numeric(18)    not null								,
    ac_categ_cd         varchar(15)                   					,
    ac_categ_title      varchar(50)    not null								,
    print_pos           numeric(8,4)                  					,
    notes               varchar(500)                  					,
    primary key (ac_categ_ix)
);

grant all on min.df_ac_categ to min_user ;

alter table min.df_ac		
    add foreign key ac_categ_ix (ac_categ_ix)
       references min.df_ac_categ (ac_categ_ix)		;

alter table min.df_acsl_gr		
    add foreign key acsl_categ_ix (ac_categ_ix)
       references min.df_ac_categ (ac_categ_ix)		;

CREATE TABLE "min"."d$_acgr_range"
        ("session_id" numeric(18,0)  ,
       "acgroup_ix" numeric(18,0)  ,
       "ac_ix" numeric(18,0)  ,
       "unique_val" varchar(60)  );

CREATE VIEW min.vd$_acgr_range AS
select distinct session_id,ac_ix from min.d$_acgr_range;
 
GRANT ALL ON min.vd$_acgr_range TO min_user ;

create view min.vdf_acgroup_exp
	as	
	select 	isnull(level_0.print_pos ,1) as pos_0,
		isnull(level_0.acgroup_title ,'') as group_0,
		isnull(level_1.print_pos ,1) as pos_1,
		isnull(level_1.acgroup_title ,'') as group_1,
		isnull(level_2.print_pos ,1) as pos_2,
		isnull(level_2.acgroup_title ,'') as group_2,
		isnull(level_3.print_pos ,1) as pos_3,
		isnull(level_3.acgroup_title ,'') as group_3,
		isnull(level_4.print_pos ,1) as pos_4,
		isnull(level_4.acgroup_title ,'') as group_4,
		isnull(level_5.print_pos ,1) as pos_5,
		isnull(level_5.acgroup_title ,'') as group_5,
		gr.acgroup_ix
	   from
		min.df_acgroup_exp  gr 
		left outer join min.df_acgroup_exp level_0 on  gr.root_acgroup_ix = level_0.acgroup_ix
		left outer join min.df_acgroup_exp level_1 on  gr.level1_ix = level_1.acgroup_ix		
		left outer join min.df_acgroup_exp level_2 on  gr.level2_ix = level_2.acgroup_ix
		left outer join min.df_acgroup_exp level_3 on  gr.level3_ix = level_3.acgroup_ix
		left outer join min.df_acgroup_exp level_4 on  gr.level4_ix = level_4.acgroup_ix
		left outer join min.df_acgroup_exp level_5 on  gr.level5_ix = level_5.acgroup_ix
;
		
grant all on min.vdf_acgroup_exp to min_user;


create table min.tmp_trial
(	session_id			numeric(18,0),
	row_type				integer,
	row_type_1			integer,
	ac_ix					numeric(18,0),
	acsl_gr_ix			numeric(18,0),
	ac_categ_ix			numeric(18,0),
	acgroup_ix			numeric(18,0),
	pb_cd					varchar(50),
	fa_year				integer,
	fa_month				integer,
	fa_amt				numeric(18,2),
	fa_amt_1				numeric(18,2),
	fa_amt_2				numeric(18,2)
);

grant all on min.tmp_trial to min_user;

	
create view min.vdf_acgroup_all_level
as	
select 	
		5 as level_no,
		gr.acgroup_ix as acgroup_ix,
		level_0.print_pos as pos_0,
		level_0.acgroup_title as group_0,
		level_0.acgroup_ix as level0_ix,
		level_1.print_pos as pos_1,
		level_1.acgroup_title as group_1,
		level_1.acgroup_ix as level1_ix,
		level_2.print_pos as pos_2,
		level_2.acgroup_title as group_2,
		level_2.acgroup_ix as level2_ix,
		level_3.print_pos as pos_3,
		level_3.acgroup_title as group_3,
		level_3.acgroup_ix as level3_ix,
		level_4.print_pos as pos_4,
		level_4.acgroup_title as group_4,
		level_4.acgroup_ix as level4_ix,
		level_5.print_pos as pos_5,
		level_5.acgroup_title as group_5,
		level_5.acgroup_ix as level5_ix,
		null as pos_6,
		null as group_6,
		null as level6_ix
from
		min.df_acgroup_exp  gr,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3,
		min.df_acgroup_exp  level_4,
		min.df_acgroup_exp  level_5
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix
		and gr.level4_ix = level_4.acgroup_ix
		and gr.level5_ix = level_5.acgroup_ix

union all

select 
		4 ,	
		gr.acgroup_ix,
		level_0.print_pos,
		level_0.acgroup_title,
		level_0.acgroup_ix,
		null,
		null,
		null,
		level_1.print_pos,
		level_1.acgroup_title,
		level_1.acgroup_ix,
		level_2.print_pos,
		level_2.acgroup_title,
		level_2.acgroup_ix,
		level_3.print_pos,
		level_3.acgroup_title,
		level_3.acgroup_ix,
		level_4.print_pos,
		level_4.acgroup_title,
		level_4.acgroup_ix,
		level_5.print_pos,
		level_5.acgroup_title,
		level_5.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_5 on gr.level5_ix = level_5.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3,
		min.df_acgroup_exp  level_4
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix
		and gr.level4_ix = level_4.acgroup_ix

union all

select 
		3 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix ,
		level_2.print_pos ,
		level_2.acgroup_title ,
		level_2.acgroup_ix ,
		level_3.print_pos ,
		level_3.acgroup_title ,
		level_3.acgroup_ix,
		level_4.print_pos,
		level_4.acgroup_title,
		level_4.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_4 on gr.level4_ix = level_4.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2,
		min.df_acgroup_exp  level_3
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix
		and gr.level3_ix = level_3.acgroup_ix

union all

select 
		2 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix ,
		level_2.print_pos ,
		level_2.acgroup_title ,
		level_2.acgroup_ix, 
		level_3.print_pos,
		level_3.acgroup_title,
		level_3.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_3 on gr.level3_ix = level_3.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1,
		min.df_acgroup_exp  level_2
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix
		and gr.level2_ix = level_2.acgroup_ix

union all

select 
		1 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos ,
		level_1.acgroup_title ,
		level_1.acgroup_ix, 
		level_2.print_pos,
		level_2.acgroup_title,
		level_2.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_2 on gr.level2_ix = level_2.acgroup_ix,
		min.df_acgroup_exp  level_0,
		min.df_acgroup_exp  level_1
where
		gr.root_acgroup_ix = level_0.acgroup_ix
		and gr.level1_ix = level_1.acgroup_ix

union all

select 
		0 ,	
		gr.acgroup_ix,
		level_0.print_pos ,
		level_0.acgroup_title ,
		level_0.acgroup_ix ,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		level_1.print_pos,
		level_1.acgroup_title,
		level_1.acgroup_ix
from
		min.df_acgroup_exp  gr
		left outer join min.df_acgroup_exp level_1 on gr.level1_ix = level_1.acgroup_ix,
		min.df_acgroup_exp  level_0
where
		gr.root_acgroup_ix = level_0.acgroup_ix
;
		
grant all on min.vdf_acgroup_all_level to min_user;

drop table min.tmp_cash_flow ;

create table min.tmp_cash_flow
				(	session_id numeric(18,0) not null,
					co_ix numeric(18,0) not null,
					fa_ix numeric(18,0) not null,
					pb_ix numeric(18,0) not null,
					fa_date date,
					ac_ix numeric(18,0) not null,
					drcr char(1),
					amt numeric(18,2) ) ;

grant all on min.tmp_cash_flow to min_user ;

drop view	min.vdf_ac	;

create view 	min.vdf_ac
(	
	ac_ix, acsl_gr_ix, ac_categ_ix		
)	
as		
select 	ac.ac_ix, ac.acsl_gr_ix, ac.ac_categ_ix		 	
from		min.df_ac			ac,
			min.df_ac_categ	gc							
where		ac.ac_categ_ix = gc.ac_categ_ix		

union all	

select 	ac.ac_ix, ac.acsl_gr_ix, ag.ac_categ_ix		 	
from		min.df_ac			ac,
			min.df_acsl_gr		ag									
where		ac.acsl_gr_ix = ag.acsl_gr_ix		

;

grant all on min.vdf_ac to min_user	;	


// //  Hire Purchase System For Fleet  // //

drop table	min.tmp_month_pos	;

drop table	min.tr_pymnt_detl	;

drop table	min.tr_pymnt	;

drop table	min.tr_agrmnt_detl	;

drop table	min.tr_agrmnt	;

drop table	min.df_financer	;

create table 	min.df_financer		
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	financer_ix			numeric(18,0)	not null								,
	financer_cd			varchar(20)												,
	financer_title		varchar(100)											,
	financer_addr		varchar(500)											,
	notes					varchar(500)											,
	primary key (financer_ix)		
);

grant all on min.df_financer to min_user		;	

create table 	min.tr_agrmnt
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	agrmnt_ix			numeric(18,0)	not null								,
 	agrmnt_no			varchar(20)												,
 	agrmnt_dt			date														,
 	co_ix					numeric(18,0)											,
 	vehicle_ix			numeric(18,0)											,
 	financer_ix			numeric(18,0)											,
 	ac_ix					numeric(18,0)											,
	expired_yn			varchar(1)												,
	expired_dt			date														,
	no_of_instl			numeric(5,0)											,			
	asset_amt			numeric(12,2)											,
	initial_hire		numeric(12,2)											,
	finance_amt			numeric(12,2)											,
	hire_perc			numeric(12,2)											,
	hire_period			numeric(12,2)											,
	hire_chrg			numeric(12,2)											,
	first_insur_chrg	numeric(12,2)											,
	rest_insur_chrg	numeric(12,2)											,	
	stax_amt				numeric(12,2)											,
	tot_outst			numeric(12,2)											,
	notes					varchar(500)											,
	primary key (agrmnt_ix)														,		
	foreign key agh_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key agh_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)	,
	foreign key agh_veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix)	,
	foreign key agh_fin_ix_fk (financer_ix)	references min.df_financer (financer_ix)		
);

grant all on min.tr_agrmnt to min_user		;	

create table	min.tr_agrmnt_detl	
(	
	agrmnt_detl_ix		numeric(18,0)	not null								,
	agrmnt_ix			numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	instl_no				varchar(20)												,
	instl_due_dt		date														,
	instl_amt			numeric(12,2)											,
	bank_ac_ix			numeric(18,0)											,
	chq_no				varchar(20)												,
	chq_dt				date														,
	chq_amt				numeric(12,2)											,
	notes					varchar(500)											,
	primary key	(agrmnt_detl_ix)												,
	foreign key agd_master_ix_fk (agrmnt_ix)	references min.tr_agrmnt (agrmnt_ix)	,	
	foreign key agd_bkac_ix_fk (bank_ac_ix)	references min.df_ac (ac_ix)		
);   

grant all on min.tr_agrmnt_detl to min_user		;	

create table 	min.tr_pymnt
(
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)											  	,
	min_stat				varchar(50)											  	,
 	pymnt_ix				numeric(18,0)	not null								,
 	docno					varchar(20)												,
 	docdt					date														,
 	co_ix					numeric(18,0)											,
 	financer_ix			numeric(18,0)											,
	bank_ac_ix			numeric(18,0)											,
	amt					numeric(12,2)											,
	narration			varchar(2000)											,
 	fa_ix					numeric(18,0)											,
	notes					varchar(500)											,
   fa_post_yn			varchar(1)												,
	primary key (pymnt_ix)														,		
	foreign key pyh_co_ix_fk (co_ix)	references min.df_co (co_ix)	,
	foreign key pyh_fin_ix_fk (financer_ix)	references min.df_financer (financer_ix)	,		
	foreign key pyh_bkac_ix_fk (bank_ac_ix)	references min.df_ac (ac_ix)	,
);

grant all on min.tr_pymnt to min_user		;	

create table	min.tr_pymnt_detl	
(	
	pymnt_detl_ix		numeric(18,0)	not null								,
	pymnt_ix				numeric(18,0)	not null								,
	slno					numeric(5,0)											,
 	vehicle_ix			numeric(18,0)											,
	agrmnt_detl_ix		numeric(18,0)											,
	instl_no				varchar(20)												,
	amt					numeric(12,2)											,
	chq_no				varchar(20)												,
	chq_dt				date														,
	receipt_no			varchar(20)												,
	receipt_dt			date														,
 	ac_ix					numeric(18,0)											,
	notes					varchar(500)											,
	primary key	(pymnt_detl_ix)												,
	foreign key pyd_master_ix_fk (pymnt_ix)	references min.tr_pymnt (pymnt_ix)	,	
	foreign key pyd_veh_ix_fk (vehicle_ix)	references min.df_vehicle (vehicle_ix)	,
	foreign key pyd_agd_ix_fk (agrmnt_detl_ix)	references min.tr_agrmnt_detl (agrmnt_detl_ix)	,	
	foreign key pyd_ac_ix_fk (ac_ix)	references min.df_ac (ac_ix)											
);   

grant all on min.tr_pymnt_detl to min_user		;	

create table 	min.tmp_month_pos		
(	
	session_id				numeric(18,0)	not null				,
	co_ix 					numeric(18,0)	not null				,
	financer_ix				numeric(18,0)							,
	agrmnt_ix				numeric(18,0)							,
	agrmnt_detl_ix			numeric(18,0)							,
	instl_due_dt			date										,
	agrmnt_no				varchar(20)								,
	instl_no					varchar(20)								,
	instl_amt				numeric(12,2)							,
	rcpt_dt					date										,
	chq_amt					numeric(12,2)							,
	no_of_days				numeric(6,0)							,
	bal_amt					numeric(12,2)							,
	tot_days					numeric(6,0)							,
	od_intt_1				numeric(12,2)							,
	od_intt_amt_1			numeric(12,2)							,
	od_intt_2				numeric(12,2)							,
	od_intt_amt_2			numeric(12,2)								
);

grant all on min.tmp_month_pos to min_user		;	

