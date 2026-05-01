// //  Tables For New Hire Purchase & Fixed Deposit System  // //

//	//	Latest Updation On : 20th Sep 2002


//Voucher Details

drop table	min.tr_fa	;

create table	min.tr_fa					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	fa_ix					numeric(18,0)	not null								,
	co_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	ref_no				varchar(20)												,
	fa_date				date														,  
	narration     		varchar(2000) 											,
	notes		 			varchar(500) 											,
	acyear_ix	  		numeric(18,0) 											,
	primary key (fa_ix)															,
	foreign key fh_co_fk (co_ix)	references min.df_co (co_ix)		,	
	foreign key fh_pb_fk (pb_ix)	references min.df_pb (pb_ix)							
);

grant all on min.tr_fa to min_user		;	

create index	fh_fa_date
	on	min.tr_fa	(fa_date)	;


drop table	min.tr_fa_detl	;

create table	min.tr_fa_detl					
(	
	fa_detl_ix			numeric(18,0)	not null								,
	fa_ix					numeric(18,0)	not null								,
	slno					numeric(5,0)											,
	ac_ix					numeric(18,0)											,
	drcr					char(1)													,
	amt					numeric(15,2)											,
	narration			varchar(2000)											,
	notes					varchar(500) 											,
	cq_no		 			varchar(20)												,
	cq_clg_dt			date														,
	cost_ix		  		numeric(18,0)											,
	adj_id				numeric(18,0) 											,
	orig_adj_id			numeric(18,0) 											,
	print_summary		varchar(10)												,
	agrmnt_detl_ix		numeric(18,0) 											,
	agrmnt_ix			numeric(18,0) 											,
	inex_ix				numeric(18,0) 											,
	fa_date				date														,			
	ref_no				varchar(30)												,
	co_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	acyear_ix			numeric(18,0)											,
	fd_ix					numeric(18,0)											,
	pabl_ix				numeric(18,0)											,
	deis_ix				numeric(18,0)											,			
	instl_detl			varchar(100)											,						
	instl_no				numeric(5,0)											,	
	primary key (fa_detl_ix)													,
	foreign key fd_master_fk (fa_ix)	references min.tr_fa (fa_ix)	,		
	foreign key fd_ac_fk (ac_ix)	references min.df_ac (ac_ix)		,
	foreign key fd_cost_fk (cost_ix)	references min.df_cost (cost_ix)		,
	foreign key fd_inex_fk (inex_ix)	references min.df_inex (inex_ix)		

);

grant all on min.tr_fa_detl to min_user		;	

create index	fa_agrmnt_detl_ix
	on	min.tr_fa_detl	(agrmnt_detl_ix)	;

create index	fd_fa_date
	on	min.tr_fa_detl	(fa_date)	;	

create index fd_fix_dep_ix on min.tr_fa_detl ( fd_ix );
create index fd_deis_ix on min.tr_fa_detl ( deis_ix );
create index fd_pabl_ix on min.tr_fa_detl ( pabl_ix );
create index fd_ag_ix on min.tr_fa_detl ( agrmnt_ix );
create index fd_agd_ix on min.tr_fa_detl ( agrmnt_detl_ix );



//Temporary Table For Trial Balance

drop table min.tmp_trial_hp	;	

create table min.tmp_trial_hp
(	session_id			numeric(18,0),
	co_ix					numeric(18,0),
	ac_ix					numeric(18,0),
	agrmnt_ix			numeric(18,0),
	fd_ix					numeric(18,0),
	net_amt				numeric(12,2)
)
;

grant all on min.tmp_trial_hp to min_user;


//Create A/c List

drop table	min.df_aclist	;

create table	min.df_aclist	
(	
	min_uid				varchar(50)		not null default current user	,
   min_mid        	varchar(50)												,
   min_stat       	varchar(50)												,
 	aclist_ix			numeric(18,0)	not null								,
 	co_ix					numeric(18,0)											,
	aclist_name			varchar(50)		not null								,
	notes					varchar(500)											,	
	primary key	( aclist_ix )													
);	

grant all on min.df_aclist to min_user		;	


drop table	min.df_aclist_detl	;

create table min.df_aclist_detl				
(	
	aclist_detl_ix		numeric(18,0)	not null								,		
	aclist_ix			numeric(18,0)	not null								,		
	slno					numeric(5,0)											,		
	ac_ix					numeric(18,0)	not null								,	
 	co_ix					numeric(18,0)											,
	aclist_name			varchar(50)		not null								,
	primary key	( aclist_detl_ix )											,	
	foreign key aclist_master_fk (aclist_ix)	references min.df_aclist (aclist_ix)			
);

grant all on min.df_aclist_detl to min_user		;	
 
create unique index 	aclist_ac		
	on	min.df_aclist_detl	( aclist_name, ac_ix )	;


create unique index 	ac_cd_co_ix		
	on	min.df_ac	( ac_cd, co_ix )	;



drop table min.tmp_trial	;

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
)	;

grant all on min.tmp_trial to min_user	;


drop view min.vdf_acgroup_all_level ;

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
