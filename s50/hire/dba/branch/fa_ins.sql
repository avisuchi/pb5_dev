//	//	fa_ins.sql To Be Executed At All Branches	//	//

//	//	Latest Updation On : 19th Sep 2002



drop table min.tmp_trial;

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


DROP VIEW min.vdf_acgroup_all_level ;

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
