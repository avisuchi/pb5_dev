drop view  "min"."vdf_rent_elec_bill_title"
;
drop table "min"."ti_elec_gen_detl"
;
drop table "min"."ti_elec_gen"
;
drop table "min"."ti_rent_gen"
;
drop TABLE "min"."df_rent_prd"
;
drop table "min"."tr_elec_mtr_read"
;
drop table "min"."df_elec_mtr"
;
drop table "min"."df_unit"
;
drop table "min"."df_co_rent_elec"
;

/* ============================================================ */
/*   Table: df_co_rent_elec                                     */
/* ============================================================ */
create table min.df_co_rent_elec
(
	min_uid					varchar(50)	 DEFAULT current user,
	min_mid					varchar(50) 						,
	min_stat					varchar(50)  						,
   rent_elec_co_ix		numeric(18,0)			not null	,
   co_ix             	numeric(18,0)            		,
   elec_ac_ix        	numeric(18,0)                 ,
	co_prem_cd				varchar(50)							,
	premises_address		varchar(200)						,
   rent_comp_1_title 	varchar(50)                   ,
   rent_comp_1_hdg   	varchar(30)                   ,
   rent_comp_1_ac_ix 	numeric(18,0)                 ,
   rent_comp_2_title 	varchar(50)                   ,
   rent_comp_2_hdg   	varchar(30)                   ,
   rent_comp_2_ac_ix 	numeric(18,0)                 ,
   rent_comp_3_title 	varchar(50)                   ,
   rent_comp_3_hdg   	varchar(30)                   ,
   rent_comp_3_ac_ix 	numeric(18,0)                 ,
   rent_comp_4_title 	varchar(50)                   ,
   rent_comp_4_hdg   	varchar(30)                   ,
   rent_comp_4_ac_ix 	numeric(18,0)                 ,
   rent_comp_5_title  	varchar(50)                   ,
   rent_comp_5_hdg    	varchar(30)                   ,
   rent_comp_5_ac_ix  	numeric(18,0)                 ,
	memo_comp_1_title		varchar(50)							,
	memo_comp_1_hdg		varchar(50)							,
	memo_comp_2_title		varchar(50)							,
	memo_comp_2_hdg		varchar(50)							,
	title_copy_1			varchar(100)						,
	title_copy_2			varchar(100)						,
	title_copy_3			varchar(100)						,
	title_copy_4			varchar(100)						,
   primary key (rent_elec_co_ix),
	foreign key FK_DF_PREMI_51_DF_CO_El (elec_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_1_DF_CO_El (rent_comp_1_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_2_DF_CO_El (rent_comp_2_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_3_DF_CO_El (rent_comp_3_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_4_DF_CO_El (rent_comp_4_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_5_DF_CO_El (rent_comp_5_ac_ix)
       references min.df_ac (ac_ix),
	foreign key FK_DF_PREMI_CO_ix (co_ix)
       references min.df_co (co_ix)
	
);

grant all on min.df_co_rent_elec to min_user
;

/* ============================================================ */
/*   Table: df_unit                                         	*/
/* ============================================================ */
create table min.df_unit
(
	min_uid						varchar(50)	 DEFAULT current user,
	min_mid						varchar(50) 							,
	min_stat						varchar(50)  							,
   unit_ix        			numeric(18,0)         not null	,
   rent_elec_co_ix    		numeric(18,0)                 	,
   occu_rent_ac_ix    		numeric(18,0)                 	,
   occu_elec_ac_ix    		numeric(18,0)                 	,
   occupier_name      		varchar(50)                   	,
   unit_code      			varchar(15)                   	,
   unit_address   			varchar(200)                  	,
	premises_no					varchar(200)							,
	premises_area				numeric(8,2)							,
   billing_address    		varchar(200)                  	,
	curr_rent_dt				date										,
	revi_rent_dt				date										,
	stop_bill     				char(2)									,
	revi_remarks				varchar(200)							,
	rent_bill_no				varchar(20)								,
	elec_bill_no				varchar(20)								,
	bill_hdg						varchar(100)							,
	bill_particulars			varchar(500)							,
	bill_ftr						varchar(100)							,
   rent_comp_1_rate   		numeric(12,2)                 	,
   rent_comp_1_title  		varchar(50)                   	,
   rent_comp_2_rate   		numeric(12,2)                 	,
   rent_comp_2_title  		varchar(50)                   	,
   rent_comp_3_rate   		numeric(12,2)                 	,
   rent_comp_3_title  		varchar(50)                   	,
   rent_comp_4_rate   		numeric(12,2)                 	,
   rent_comp_4_title  		varchar(50)                   	,
   rent_comp_5_rate   		numeric(12,2)                 	,
   rent_comp_5_title  		varchar(50)                   	,
	memo_comp_1_title			varchar(50)								,
	memo_comp_2_title			varchar(50)								,
   primary key (unit_ix),
   unique (unit_code),
	foreign key FK_DF_PREMI_rent_elec_co (rent_elec_co_ix)
       references min.df_co_rent_elec (rent_elec_co_ix)
);

grant all on min.df_unit to min_user
;

/* ============================================================ */
/*   Table: df_elec_mtr		                                    */
/* ============================================================ */
create table min.df_elec_mtr
(	slno						numeric(5,0)						,
	elec_mtr_ix 		   numeric(18,0)         	not null,
   unit_ix					numeric(18,0)                	,
	meter_no  	      	varchar(15)                  	,
   meter_rent      	  	numeric(8,2)                 	,
   defa_elec_rate  	  	numeric(8,2)                 	,
   print_pos       	  	varchar(15)                  	,
  	max_mtr_read 			numeric(18,0)						,
	primary key (elec_mtr_ix),
	foreign key FK_DF_ELECT_FK_PREMIS_DF_PREMI (unit_ix)
       references min.df_unit (unit_ix) 
);

grant all on min.df_elec_mtr to min_user
;
/* ============================================================ */
/*   Table: df_rent_prd			                                  */
/* ============================================================ */

CREATE TABLE "min"."df_rent_prd"
(	"min_uid" 					varchar(50)  DEFAULT current user,
  	"min_mid" 					varchar(50)  ,
  	"min_stat" 					varchar(50)  ,
  	"prd_ix" 					numeric(18,0) NOT NULL ,
  	"prd_title" 				varchar(50) NOT NULL ,
  	"prd_fr_dt" 				date  ,
  	"prd_to_dt" 				date  ,
  	"prd_no_days" 				numeric(5,2) NOT NULL,
 PRIMARY KEY ("prd_ix")
);

grant all on "min"."df_rent_prd" to min_user
;

/* ============================================================ */
/*   Table: tr_elec_mtr_read                                  */
/* ============================================================ */
create table min.tr_elec_mtr_read
(
	min_uid							varchar(50)	 DEFAULT current user,
	min_mid							varchar(50) 							,
	min_stat							varchar(50)  							,
	elec_mtr_read_ix				numeric(18,0)			not null	,
	elec_mtr_ix						numeric(18,0)						,
	prd_ix							numeric(18,0)						,
	read_dt							date									,
	prv_dt							date									,
	unit_read						numeric(12,0)						,
	prv_unit_read					numeric(12,0)						,
	unit_diff						numeric(12,0)						,
	primary key(elec_mtr_read_ix),
FOREIGN KEY tr_elecmtr_read_f1 (elec_mtr_ix) 
		REFERENCES min.df_elec_mtr,
FOREIGN KEY tr_elecmtr_read_f2 (prd_ix) 
		REFERENCES min.df_rent_prd
);

grant all on min.tr_elec_mtr_read to min_user
;

/* ============================================================ */
/*   Table: ti_rent_gen			                                  */
/* ============================================================ */

CREATE TABLE min.ti_rent_gen
(	min_uid 					varchar(50)  DEFAULT current user,
	min_mid 					varchar(50)  ,
	min_stat 				varchar(50)  ,
	rent_gen_ix 			numeric(18,0) NOT NULL ,
	prd_ix 					numeric(18,0) NOT NULL ,
	rent_elec_co_ix		numeric(18,0) NOT NULL ,
	co_ix 					numeric(18,0)  ,
	fa_ix 					numeric(18,0)	,
	adj_id					numeric(18,0)	,
	pb_ix						numeric(18,0)	,
	unit_ix					numeric(18,0)	,
   occu_rent_ac_ix    	numeric(18,0)  ,
	rent_bill_no			varchar(20)		,
	rent_bill_dt			date				,
	comp_1_amt	 			numeric(12,2)  ,
	comp_2_amt 				numeric(12,2)  ,
	comp_3_amt 				numeric(12,2)  ,
	comp_4_amt 				numeric(12,2)  ,
	comp_5_amt 				numeric(12,2)  ,
	tot_amt					numeric(12,2)	,
	PRIMARY KEY (rent_gen_ix)				, 
	FOREIGN KEY ti_rent_gen_f3 (rent_elec_co_ix) 
		REFERENCES min.df_co_rent_elec , 
	FOREIGN KEY ti_rent_gen_f1 (prd_ix) 
		REFERENCES min.df_rent_prd ,
	FOREIGN KEY ti_rent_gen_f2 (occu_rent_ac_ix) 
		REFERENCES min.df_ac,
	FOREIGN KEY ti_rent_gen_f4 (co_ix) 
		REFERENCES min.df_co,
	FOREIGN KEY ti_rent_gen_f5 (unit_ix) 
		REFERENCES min.df_unit
);

grant all on min.ti_rent_gen to min_user
;

/* ============================================================ */
/*   Table: ti_elec_gen			                                  */
/* ============================================================ */

CREATE TABLE min.ti_elec_gen
(	min_uid 					varchar(50)  DEFAULT current user,
	min_mid 					varchar(50)  ,
	min_stat 				varchar(50)  ,
	elec_gen_ix 			numeric(18,0) NOT NULL ,
	prd_ix 					numeric(18,0) NOT NULL ,
	rent_elec_co_ix		numeric(18,0) NOT NULL ,
	co_ix 					numeric(18,0)  ,
	fa_ix 					numeric(18,0)	,
	adj_id					numeric(18,0)	,
	pb_ix						numeric(18,0)	,
	unit_ix					numeric(18,0)	,
   occu_elec_ac_ix    	numeric(18,0)  ,
	elec_bill_no			varchar(20)		,
	elec_bill_dt			date				,
	bill_due_dt				date				,
	total_amt				numeric(12,2)	,			
	PRIMARY KEY (elec_gen_ix)				, 
	FOREIGN KEY ti_elec_gen_f3 (rent_elec_co_ix) 
		REFERENCES min.df_co_rent_elec , 
	FOREIGN KEY ti_elec_gen_f1 (prd_ix)
		REFERENCES min.df_rent_prd ,
	FOREIGN KEY ti_elec_gen_f2 (occu_elec_ac_ix) 
		REFERENCES min.df_ac,
	FOREIGN KEY ti_elec_gen_f4 (co_ix) 
		REFERENCES min.df_co,
	FOREIGN KEY ti_elec_gen_f5 (unit_ix) 
		REFERENCES min.df_unit
);

grant all on min.ti_elec_gen to min_user
;

/* ============================================================ */
/*   Table: ti_elec_gen_detl			                                  */
/* ============================================================ */

create table min.ti_elec_gen_detl
(
	elec_gen_detl_ix		numeric(18,0)	,
	elec_gen_ix 			numeric(18,0) NOT NULL ,
	elec_mtr_ix				numeric(18,0)	,
	elec_mtr_read_ix		numeric(18,0)	,
	read_dt					date				,
	prv_read_dt				date				,
	unit_read				numeric(12,0)	,
	prv_unit_read			numeric(12,0)	,
	unit_diff				numeric(12,0)	,
   meter_rent      	  	numeric(8,2)   ,
   defa_elec_rate  	  	numeric(8,2)   ,
	tot_elec_chrg			numeric(8,2)	,
	elec_chrg				numeric(8,2)	,
	primary key	(elec_gen_detl_ix),
	foreign key elec_gen_detl_fk1	 (elec_mtr_ix)
		references min.df_elec_mtr,
	foreign key elec_gen_detl_fk2	 (elec_mtr_read_ix)
		references min.tr_elec_mtr_read,
	foreign key elec_gen_detl_fk3	 (elec_gen_ix)
		references min.ti_elec_gen
);

grant all on min.ti_elec_gen_detl to min_user
;


/* =============================================================== */
/* View : min.vdf_rent_elec_bill_title                             */
/* =============================================================== */

create view 	min.vdf_rent_elec_bill_title
(	
	prem_ix, slno, title_copy		
)	
as		
select 	rent_elec_co_ix, 1, title_copy_1 	
from 		min.df_co_rent_elec	
where 	title_copy_1 is not null 
and 		title_copy_1 <> ''

union all	

select 	rent_elec_co_ix, 2, title_copy_2 	
from 		min.df_co_rent_elec	
where 	title_copy_2 is not null 
and 		title_copy_2 <> ''

union all

select 	rent_elec_co_ix, 3, title_copy_3 	
from 		min.df_co_rent_elec	
where 	title_copy_3 is not null 
and 		title_copy_3 <> ''

union all

select 	rent_elec_co_ix, 4, title_copy_4 	
from 		min.df_co_rent_elec	
where 	title_copy_4 is not null 
and 		title_copy_4 <> ''
;

grant all on min.vdf_rent_elec_bill_title to min_user
;	