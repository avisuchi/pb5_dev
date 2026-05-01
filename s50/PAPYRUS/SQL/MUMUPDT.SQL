INSERT INTO min.menu VALUES (
	110,
	 NULL  ,
	'Hosiery',
	'',
	null,
	'',
	'');
INSERT INTO min.menu VALUES (
	111,
	110,
	'Item Info',
	'',
	'w_df_hos_item_1',
	'',
	'');
INSERT INTO min.menu VALUES (
	112,
	110,
	'Challan/Invoice Entry',
	'',
	'w_tr_hos_inv_1',
	NULL,
	NULL);
Update min.menu
set window = 'w_df_hos_st_1'
where menu_ix = 1100000031 ;
commit ;

INSERT INTO min.df_fa_post VALUES (
	113,
	'd_tr_hos_inv_1'  ,
	'pb_ix',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	114,
	'd_tr_hos_inv_1'  ,
	'sale_amt',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	115,
	'd_tr_hos_inv_1'  ,
	'st_amt',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	116,
	'd_tr_hos_inv_1'  ,
	'sur_amt',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	117,
	'd_tr_hos_inv_1'  ,
	'tot_amt',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	118,
	'd_tr_hos_inv_1'  ,
	'adj_amt',
	null,
	null,
	null,
	);
INSERT INTO min.df_fa_post VALUES (
	119,
	'd_tr_hos_inv_1'  ,
	'ro_amt',
	null,
	null,
	null,
	);
commit ;

INSERT INTO minsys.min_const VALUES (
	120,
	' ',
	'phone',
	'2016997/2062732/2064469',
	null,
	null,
   null
	);
INSERT INTO minsys.min_const VALUES (
	121,
	' ',
	'fax',
	'91-022-2069256',
	null,
	null,
   null
	);
INSERT INTO minsys.min_const VALUES (
	122,
	' ',
	'notice',
	'I/We hereby certify that my/our Registration Certificate under the B.S.T. Act. 1959 is in force on the date on which the sales of the goods specified in this bill/cash memorandum is made by me/us and that the transaction of sales covered by this bill/cash memorandum has been effected by me/us in the regular course of my/our business.',
	null,
	null,
   null
	);
commit ;
INSERT INTO min.menu VALUES (
	123,
	 1000000026,
	'Grouping for B/S and P/L',
	'',
	'w_df_acgroup_1',
	'',
	'');
INSERT INTO min.menu VALUES (
	124,
	 1000000028,
	'Statement of Accounts',
	'',
	'w_acgr_bal_stmt',
	'',
	'');
commit ;

INSERT INTO min.menu VALUES (
	125,
	1100159162,
	'Cust Label Printing',
	'',
	'w_cust_label',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	126,
	1000000026,
	'Customer Group Info',
	'',
	'w_df_cust_group_1',
	NULL,
	NULL);

Update min.menu
set window = 'w_outst_aged_ppr_skccmum'
where menu_ix = 1100010824 ;
commit ;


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
 
GRANT ALL ON "min"."d$_acgr_range" TO min_user ;


 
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
  GRANT ALL ON min.vdf_acgroup_exp TO min_user ;

create table min.tmp_cust_label
(mult_row numeric(18,0));
grant all on  min.tmp_cust_label to min_user ;

alter table min.tr_chal_inv add(due_days numeric(7,0));
alter table min.df_ac add(cr_limit numeric(10,2));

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

CREATE TABLE "min"."df_hos_item"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" varchar(50)  ,
              "min_stat" varchar(50)  ,
              "item_ix" numeric(18,0) NOT NULL ,
              "item_cd" varchar(15)  ,
              "item_title" varchar(50) NOT NULL ,
              "item_uom" varchar(10)  ,
              "item_type" varchar(10)  , 
	           "item_rate" numeric(10,2) ,
              "size" varchar(20),
              "item_desc" varchar(200),
              "notes" varchar(500)              
       , PRIMARY KEY ("item_ix"));
 
CREATE UNIQUE INDEX "itemtitle"
        ON "min"."df_hos_item"
        ("item_title",
            "item_cd");

GRANT ALL ON min.df_hos_item TO min_user ;

//Sale Tax Information

alter table min.df_st add(oth_st_rate numeric (10,2));


CREATE TABLE min.tr_hos_inv
(	min_uid 		varchar(50) NOT NULL DEFAULT current user,
	min_mid		varchar(50),
	min_stat		varchar(50),
	inv_ix		numeric(18,0),
	ac_ix			numeric(18,0) not null,
	co_ix			numeric(18,0) not null,
   acyear_ix   numeric(18,0) not null,
	inv_no		varchar(50) ,
	inv_dt		date not null,
   chal_no     varchar(50) ,  
	chal_dt		date        ,
	tot_qnty		numeric(10,2),
   Item_value	numeric(10,2),	
   fa_ix			numeric(18,0),
   st_ix       numeric(18,0),
 	st_rate numeric(10,2)  ,
  	st_amt  numeric(10,2)  ,
  	sur_rate numeric(10,2)  ,
 	sur_amt numeric(10,2)  ,
  	oth_rate numeric(10,2)  ,
 	oth_amt numeric(10,2)  ,
	narr_1 varchar(50),
	narr_1_amt	numeric(8,2),
   ro_amt    numeric(10,2)  ,
	net_amt		numeric(10,2),
   remarks		varchar(100),
	primary key (inv_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix),
	foreign key (co_ix) references min.df_co(co_ix),	
	foreign key (acyear_ix) references min.df_acyear(acyear_ix)	
)
;
grant all on min.tr_hos_inv to min_user ;

create table min.tr_hos_inv_detl
(	inv_ix		numeric(18,0),
	inv_detl_ix	numeric(18,0),
   item_ix     numeric(18,0),
	slno			numeric(4,0),
	description	varchar(500),
	qnty			numeric(8,2),
	rate			numeric(8,2),
	amount		numeric(8,2),
	
	primary key (inv_detl_ix),
	foreign key (inv_ix) references min.tr_hos_inv(inv_ix),
	foreign key (item_ix) references min.df_hos_item(item_ix)
)
;
grant all on min.tr_hos_inv_detl to min_user
;

alter table min.tr_chal_inv add(ex_inv_no varchar(20),
                                ex_inv_dt date,
                                mill_inv_no  varchar(20),
                                mill_inv_dt date,
                                mill_chal_no varchar(20),
                                mill_chal_dt date,
                                mill_con_no varchar(20),
                                mill_con_dt date);