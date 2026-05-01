alter table min.tr_fa_item add(inex_ix numeric (18,0),
foreign key (inex_ix) references min.df_inex (inex_ix));

alter table min.tr_fa_item add(veh_ix numeric (18,0),
foreign key (veh_ix) references min.df_veh (veh_ix));

alter table min.tr_fa_item add(trip_ix numeric (18,0),
foreign key (trip_ix) references min.tr_trip (trip_ix));

DROP VIEW min.vdf_acgroup_all_level ;

DROP VIEW min.vdf_acgroup_exp ;

DROP VIEW min.vd$_acgr_range ;

DROP TABLE "min"."d$_acgr_range" ;

DROP TABLE "min"."df_acgr" ;

DROP TABLE "min"."df_acgroup_exp" ;

DROP TABLE "min"."df_acgroup" ;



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

drop table min.tmp_trial ;
create table min.tmp_trial
(	session_id			numeric(18,0),
	row_type				integer,
	row_type_1			integer,
	ac_ix					numeric(18,0),
	co_ix					numeric(18,0),
	acsl_gr_ix			numeric(18,0),
	ac_categ_ix			numeric(18,0),
	acgroup_ix			numeric(18,0),
	pb_cd					varchar(50),
	fa_year				integer,
	fa_month				integer,
	fa_amt				numeric(18,2),
	fa_amt_1				numeric(18,2),
	fa_amt_2				numeric(18,2),
	net_amt				numeric(18,2)
);

grant all on min.tmp_trial to min_user ;