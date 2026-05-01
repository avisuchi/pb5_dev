	//		Fixed Assets Depreciation		//	//


//21st Sep 2001

alter table	min.df_asset		
add	
(	
	it_asset_gr_ix				numeric(18,0)				,	
	curr_location_ix			numeric(18,0)			
);		


alter table	min.df_asset_addcost	
add	
(	
	revalue_yn			varchar(3)				
);		
update min.df_asset_addcost	
set revalue_yn = 'N'
where revalue_yn is null ;
commit ;

//28st Sep 2001

alter table	min.tr_asset_it_depr_trn	
add	
(	
	trn_dt			date				
);		


//28th Aug 2002

alter table	min.df_location		
add	
(	
	location_site			varchar(50)			
);		



////27th Jun 2003	(Only for TESTING)

alter table	min.df_asset_disposal		
add	
(	
	addcost_ix					numeric(18,0)				
);		



//26th Mar 2004

alter table	min.tr_asset_depr_detl		
add	
(	
	n_day_nos					numeric(12,2)											,
	n_depr_amt					numeric(12,2)											,
	e_day_nos					numeric(12,2)											,
	e_depr_amt					numeric(12,2)
);		


//08 july 2004

alter table min.df_asset add(qnty numeric(10,2),
										curr varchar(50),
										curr_value numeric(10,2));

 
CREATE UNIQUE INDEX "doc_title"
        ON "min"."df_doc"
        ("doc_title" );

// oct 04

alter  table min.df_asset_addcost add (supplier varchar(50),
													qnty varchar(15));			

// nov 11

alter  table min.df_asset_disposal add (dep_for_the_year NUMERIC (10,2));

update min.df_asset_disposal	
set dep_for_the_year = 0
where dep_for_the_year is null ;
commit ;


// nov 25


drop table min.df_level1 ;
create table min.df_level1
(
min_uid varchar(50) not null	default current user	,
min_mid varchar(50),
min_stat varchar(50),
level1_ix numeric(18) primary key,
level1_cd varchar(12),
level1_title varchar(100),
narr varchar(500),
print_pos numeric(10,2),	
);

grant all on min.df_level1 to min_user ;


create unique index level1_cd
	on min.df_level1 (level1_cd asc)	;

create unique index level1_title 
	on min.df_level1 (level1_title asc)	;


drop table min.df_level2 ;
create table min.df_level2
(
min_uid varchar(50)not null	default current user	,
min_mid varchar(50),
min_stat varchar(50),
level2_ix numeric(18) primary key,
level2_cd varchar(12),
level2_title varchar(100),
narr varchar(500),
print_pos numeric(10,2),
level1_ix numeric(18),
foreign key level1 (level1_ix)	references min.df_level1 (level1_ix)
);

grant all on min.df_level2 to min_user ;

create unique index level2_cd
	on min.df_level2 (level2_cd asc)	;

create unique index level2_title 
	on min.df_level2 (level2_title asc)	;


drop table min.df_level3 ;
create table min.df_level3
(
min_uid varchar(50)not null	default current user	,
min_mid varchar(50),
min_stat varchar(50),
level3_ix numeric(18) primary key,
level3_cd varchar(12),
level3_title varchar(100),
narr varchar(500),
print_pos numeric(10,2),
level2_ix numeric(18),
foreign key level2 (level2_ix)	references min.df_level2 (level2_ix)
);

grant all on min.df_level3 to min_user ;

create unique index level3_cd
	on min.df_level3 (level3_cd asc)	;

create unique index level3_title 
	on min.df_level3 (level3_title asc)	;

alter table min.df_asset_addcost add(modvat numeric (10,2));

update min.df_asset_addcost	
set modvat  = 0
where modvat is null ;
commit ;


alter table min.df_asset_gr add(print_pos numeric(10,2));
alter table min.df_asset_gr add(level3_ix numeric (18));


ALTER TABLE min.df_asset_gr
	ADD FOREIGN KEY "level3_ix" ("level3_ix") 
	REFERENCES min.df_level3 ("level3_ix");

alter table min.df_asset_disposal add(transfer_yn char(1));

update min.df_asset_disposal	
set 	transfer_yn  = 'N'
where transfer_yn is null ;
commit ;


alter table min.dF_asset_addcost add(accu_depr_amt numeric(10,2));
update min.dF_asset_addcost	
set 	accu_depr_amt  = 0
where accu_depr_amt is null ;
commit ;



//drop table "min"."tr_asset_it_depr_detl" ;

CREATE TABLE "min"."tr_asset_it_depr_detl"
                      ("it_depr_detl_ix" numeric(18,0) NOT NULL ,
                     "it_depr_ix" numeric(18,0)  ,
                     "slno" numeric(7,0)  ,
                     "co_ix" numeric(18,0)  ,
                     "acyear_ix" numeric(18,0)  ,
                     "asset_gr_ix" numeric(18,0)  ,
                     "asset_ix" numeric(18,0)  ,
                     "addcost_ix" numeric(18,0)  ,
                     "disposal_ix" numeric(18,0)  ,
                     "location_ix" numeric(18,0)  ,
                     "cost_ix" numeric(18,0)  ,
                     "depr_method" varchar(3)  ,
                     "depr_basis" varchar(3)  ,
                     "day_nos" numeric(14,2)  ,
                     "last_gen_dt" date  ,
                     "gen_dt" date  ,
                     "op_wdv_amt" numeric(14,2)  ,
                     "depr_ba" numeric(14,2)  ,
                     "depr_rt" numeric(14,2)  ,
                     "depr_amt" numeric(14,2)  ,
                     "clo_wdv_amt" numeric(14,2)  ,
                     "revalue_yn" varchar(3)  ,
                     "depr_fully_yn" varchar(3)  ,
                     "row_type" varchar(3)  ,
                     "narration" varchar(200)  ,
                     "notes" varchar(500)  ,
                     "n_day_nos" numeric(14,2)  ,
                     "n_depr_amt" numeric(14,2)  ,
                     "e_day_nos" numeric(14,2)  ,
                     "e_depr_amt" numeric(14,2)
              , PRIMARY KEY ("it_depr_detl_ix")
       , FOREIGN KEY "dd_acyear_ix" ("acyear_ix"
       ) REFERENCES "min"."df_acyear"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_asset_ix" ("asset_ix"
       ) REFERENCES "min"."df_asset"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_addcost_ix" ("addcost_ix"
       ) REFERENCES "min"."df_asset_addcost"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_disposal_ix" ("disposal_ix"
       ) REFERENCES "min"."df_asset_disposal"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_asset_gr_ix" ("asset_gr_ix"
       ) REFERENCES "min"."df_asset_gr"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_co_ix" ("co_ix"
       ) REFERENCES "min"."df_co"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_cost_ix" ("cost_ix"
       ) REFERENCES "min"."df_cost"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_location_ix" ("location_ix"
       ) REFERENCES "min"."df_location"
       ON DELETE  RESTRICT
       , FOREIGN KEY "dd_depr_ix" ("it_depr_ix"
       ) REFERENCES "min"."tr_asset_it_depr"
       ON DELETE  RESTRICT
       );
  grant all on "min"."tr_asset_it_depr_detl" to min_user ; 


drop index "min"."tr_asset_it_depr"."dt_astgrp" ;
CREATE UNIQUE INDEX "dt_astgrp"
        ON "min"."tr_asset_it_depr"
        ("co_ix",
			"asset_gr_ix" ,
       "ref_dt" );

drop index "min"."tr_asset_depr"."dt_astgrp" ;
CREATE UNIQUE INDEX "dt_astgrp"
        ON "min"."tr_asset_depr"
        ("co_ix",
			"asset_gr_ix" ,
       "ref_dt",
		"min_mid"	 );


alter table min.dF_asset_addcost add(accu_depr_amt_it numeric(10,2));
update min.dF_asset_addcost	
set 	accu_depr_amt_it  = 0
where accu_depr_amt_it is null ;
commit ;

alter table min.df_asset_addcost add(op_bal_yn char(1));

update min.dF_asset_addcost	
set 	op_bal_yn  = 'N'
where op_bal_yn is null ;
commit ;

//new report to added
//w_asset_depr_stmt_revalue 
//w_asset_depr_stmt_yr_wise
//w_asset_anly
//w_asset_chart_all
//w_df_level1_1 - 3
//w_asset_transfer_stmt
//w_asset_gr_chart_all
//w_asset_chart_revalue
//w_asset_gr_chart_revalue
//w_tr_asset_depr_gen_it_1