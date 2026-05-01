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

