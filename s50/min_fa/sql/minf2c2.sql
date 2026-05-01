//DROP VIEW min.vdf_acgroup_all_level ;
//
//drop table min.tmp_trial;
//
//DROP VIEW min.vdf_acgroup_exp ;
//
//DROP VIEW min.vd$_acgr_range ;
// 
//drop table min.df_budget_detl;
//
//drop table min.df_budget;
//
//DROP TABLE "min"."d$_acgr_range" ;
//
//DROP TABLE "min"."df_acgr" ;
//
//DROP TABLE "min"."df_acgroup_exp" ;
//
//DROP TABLE "min"."df_acgroup" ;
//
//drop table min.df_ac_categ	;
//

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

CREATE TABLE "min"."df_acgroup"
               ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "acgroup_ix" numeric(18,0) NOT NULL ,
              "acgroup_cd" char(15)  ,
              "acgroup_title" varchar(50) NOT NULL ,
              "par_acgroup_ix" numeric(18,0)  ,
              "root_acgroup_ix" numeric(18,0)  ,
              "print_pos" numeric(5,0)  ,
              "cum_title" varchar(500)  ,
              "notes" varchar(500)  ,
              "acgroup_type" varchar(50)  ,
              "incl_remaining" char(1)  ,
              "incl_remaining_key" varchar(50)
       , PRIMARY KEY ("acgroup_ix"));
 
CREATE UNIQUE INDEX "df_acgroup unique (incl_remaining_key)"
        ON "min"."df_acgroup"
        ("incl_remaining_key" );
 
GRANT ALL ON min.df_acgroup TO min_user ;


 
CREATE TABLE "min"."df_acgroup_exp"
               ("acgroup_ix" numeric(18,0) NOT NULL ,
              "acgroup_title" varchar(50)  ,
              "level_no" numeric(2,0)  ,
              "print_pos" numeric(5,0)  ,
              "incl_remaining" char(1)  ,
              "root_acgroup_ix" numeric(18,0)  ,
              "level1_ix" numeric(18,0)  ,
              "level2_ix" numeric(18,0)  ,
              "level3_ix" numeric(18,0)  ,
              "level4_ix" numeric(18,0)  ,
              "level5_ix" numeric(18,0)
       , PRIMARY KEY ("acgroup_ix"));
 
GRANT ALL ON min.df_acgroup_exp TO min_user ;



CREATE TABLE "min"."df_acgr"
                      ("acgr_ix" numeric(18,0) NOT NULL ,
                     "slno" numeric(18,0)  ,
                     "root_acgroup_ix" numeric(18,0) NOT NULL ,
                     "acgroup_ix" numeric(18,0) NOT NULL ,
                     "ac_ix" numeric(18,0) NOT NULL ,
                     "notes" varchar(500)
              , PRIMARY KEY ("acgr_ix")
       , FOREIGN KEY "account_ix" ("ac_ix"
       ) REFERENCES "min"."df_ac"
       ON DELETE  RESTRICT
       , FOREIGN KEY "account_group_ix" ("acgroup_ix"
       ) REFERENCES "min"."df_acgroup"
       ON DELETE  RESTRICT
       );
 
CREATE UNIQUE INDEX "df_acgr unique ( ac_ix, root_acgroup_ix )"
        ON "min"."df_acgr"
        ("ac_ix" ,
       "root_acgroup_ix" );
 
GRANT ALL ON min.df_acgr TO min_user ;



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


create table min.df_budget
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	budget_ix		numeric(18,0),
	co_ix				numeric(18,0),
	budget_mnth		date,
	primary key ( budget_ix )
);

grant all on min.df_budget to min_user;

create table min.df_budget_detl
(	budget_ix		numeric(18,0),
	budget_detl_ix	numeric(18,0),
	co_ix				numeric(18,0),
	budget_mnth		date,
	slno				numeric(5,0),
	ac_ix				numeric(18,0),
	amount			numeric(18,0),
	primary key	( budget_detl_ix ),
	foreign key (budget_ix) references min.df_budget(budget_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix)
);

grant all on min.df_budget_detl to min_user;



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
