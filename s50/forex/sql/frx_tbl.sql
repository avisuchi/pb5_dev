//drop table min.tr_surdr_detl ;
//drop table min.tr_surdr ;
//drop table min.tr_purch_detl ;
//drop table min.tr_purch ;
//drop table min.tr_remit_detl ;
//drop table min.tr_remit ;
//drop table min.tr_sale_detl ;
//drop table min.tr_sale ;
//drop table min.df_tcno ;
////drop table min.df_country ;
////drop table min.df_sale_exe ;
////drop table min.df_currency_exrate ;
////drop table min.tr_currency_exrate ;
////drop table min.df_currency ;


//alter table min.df_co add licence_no    		varchar(50) ;
//
//alter table min.df_ac add(	
//	licence_no    		varchar(50) NULL,
//	party_type			varchar(10) null,
//	agt_cr_limit_amt      	numeric(12,2) NULL,
//	agt_cr_limit_day      	numeric(5,0) NULL,
//	agt_comm_rt_cn        	numeric(7,2) NULL,
//	agt_comm_rt_tc        	numeric(7,2) NULL,
//	cust_comm_rt  				numeric(7,2) NULL,
//	tds_perc						numeric(7,2) NULL,
//	tds_exmp_amt				numeric(7,2) NULL);
//
//CREATE TABLE min.df_currency
//(
//	min_uid       		varchar(50) NOT NULL DEFAULT current user,
//	min_mid       		varchar(50) NULL,
//	min_stat      		varchar(50) NULL,
//	currency_ix   		numeric(18,0) NOT NULL,
//	currency_cd   		varchar(20) NULL,
//	currency_title        	varchar(50) NULL,
//	currency_country      	varchar(50) NULL,
//	tc_exists     		varchar(3) NULL,
//	notes 			varchar(500) NULL,
//	cn_sale_ac_ix 		numeric(18,0) NULL references min.df_ac(ac_ix),
//	tc_sale_ac_ix 		numeric(18,0) NULL references min.df_ac(ac_ix),
//	cn_purch_ac_ix        	numeric(18,0) NULL references min.df_ac(ac_ix),
//	tc_purch_ac_ix        	numeric(18,0) NULL references min.df_ac(ac_ix),
//	cn_stmt_ac_ix 		numeric(18,0) NULL references min.df_ac(ac_ix),
//	tc_stmt_ac_ix 		numeric(18,0) NULL references min.df_ac(ac_ix),
//	PRIMARY KEY (currency_ix)
//) ;
//
//grant all on min.df_currency to min user;
//	
//CREATE UNIQUE INDEX currency_cd ON min.df_currency
//(
//	currency_cd ASC
//)
//;
//
//CREATE UNIQUE INDEX currency_title ON min.df_currency
//(
//	currency_title ASC
//)
//;
//
//CREATE TABLE min.df_currency_exrate
//(
//	min_uid       		varchar(50) NOT NULL DEFAULT current user,
//	min_mid       		varchar(50) NULL,
//	min_stat      		varchar(50) NULL,
//	exrate_ix     		numeric(18,0) NOT NULL,
//	currency_ix   		numeric(18,0) NOT NULL REFERENCES min.df_currency (currency_ix),
//	tc_cn 					varchar(3) NULL,
//	exrate_dt     		date NULL,
//	exrate_sale   		numeric(8,3) NULL,
//	exrate_purch  		numeric(8,3) NULL,
//	exrate_remit  		numeric(8,3) NULL,
//	notes 					varchar(500) NULL,
//	exrate_unit   		numeric(7,2) NULL,
//	PRIMARY KEY (exrate_ix)
//);
//
//grant all on min.df_currency_exrate to min_user;
//
//CREATE TABLE min.df_sale_exe
//(
//	min_uid       		varchar(50) NOT NULL DEFAULT current user,
//	min_mid       		varchar(50) NULL,
//	min_stat      		varchar(50) NULL,
//	sale_exe_ix   		numeric(18,0) NOT NULL,
//	sale_exe_cd   		varchar(15) NULL,
//	sale_exe_title        	varchar(50) NOT NULL,
//	address       		varchar(200) NULL,
//	notes 			varchar(500) NULL,
//	PRIMARY KEY (sale_exe_ix)
//);
//
//grant all on min.df_sale_exe to min_user;
//
//CREATE UNIQUE INDEX sale_exe_cd ON min.df_sale_exe
//(
//	sale_exe_cd ASC
//)
//;
//
//CREATE UNIQUE INDEX sale_exe_title ON min.df_sale_exe
//(
//	sale_exe_title ASC
//)
//;
//
//CREATE TABLE min.df_country
//(
//	min_uid       		varchar(50) NOT NULL DEFAULT current user,
//	min_mid       		varchar(50) NULL,
//	min_stat      		varchar(50) NULL,
//	country       		varchar(100) NOT NULL,
//	nationality   		varchar(100) NULL,
//	PRIMARY KEY (country)
//);
//
//grant all on min.df_country to min_user;
//
//CREATE UNIQUE INDEX country ON min.df_country
//(
//	country ASC
//)
//;
//
CREATE TABLE min.tmp_daily_summ
(
	session_id    		numeric(18,0) NULL,
	curry_ix      		numeric(18,0) NULL,
	purch_open_bal        	numeric(15,2) NULL,
	sale_open_bal 		numeric(15,2) NULL,
	curry_purch_pub       	numeric(15,2) NULL,
	curry_purch_ad        	numeric(15,2) NULL,
	curry_purch_ffmc      	numeric(15,2) NULL,
	curry_purch_rmc       	numeric(15,2) NULL,
	curry_purch_abroad    	numeric(15,2) NULL,
	curry_sale_pub        	numeric(15,2) NULL,
	curry_sale_ad 				numeric(15,2) NULL,
	curry_sale_ffmc       	numeric(15,2) NULL,
	curry_sale_abroad     	numeric(15,2) NULL,
	curry_purch_fr 			numeric(15,2),
 	curry_sale_fr 				numeric(15,2),
 	op_sale_pub 				numeric(15,2),
 	op_tc_remt 					numeric(15,2),
 	sale_pub 					numeric(15,2),
 	tc_remt 						numeric(15,2)
)
;
//
//grant all on min.tmp_daily_summ to min_user;
//
//CREATE TABLE min.tr_currency_exrate
//(8
//	min_uid       		varchar(50) NOT NULL DEFAULT current user,
//	min_mid       		varchar(50) NULL,
//	min_stat      		varchar(50) NULL,
//	exrt_ix       		numeric(18,0) NOT NULL,
//	exrate_ix     		numeric(18,0) NOT NULL,
//	currency_ix   		numeric(18,0) NOT NULL REFERENCES min.df_currency (currency_ix),
//	tc_cn 			varchar(3) NULL,
//	exrate_dt     		datetime,
//	exrate_sale   		numeric(8,3) NULL,
//	exrate_purch  		numeric(8,3) NULL,
//	exrate_remit  		numeric(8,3) NULL,
//	exrate_unit   		numeric(7,2) NULL,
//	notes 			varchar(500) NULL,
//	PRIMARY KEY (exrt_ix)
//);
//
//grant all on min.tr_currency_exrate to min_user;
//



CREATE TABLE min.df_tcno
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	co_ix					numeric(18,0) not null references min.df_co(co_ix),
	acyear_ix			numeric(18,0) not null references min.df_acyear(acyear_ix),
	currency_ix   		numeric(18,0) not null REFERENCES "min"."df_currency" ("currency_ix"),
	tcno_ix       		numeric(18,0) NOT NULL,
	tc_preffix    		varchar(10)   NULL,
	tc_fr_no      		numeric(20,0) not NULL,
	tc_to_no      		numeric(20,0) not NULL,
	tc_denomination   numeric(10,2) not NULL,
	tc_qnty       		numeric(10,2) not NULL,
	bank_ac_ix			numeric(18,0) not null references min.df_ac(ac_ix),
	bank_ref_no   		varchar(50) NULL,	
	bank_ref_dt   		date NULL,
	notes 				varchar(500) NULL,
	sold_qnty     		numeric(18,0) NULL,
	comp_yn				char(1),	
	PRIMARY KEY (tcno_ix)
);

grant all on min.df_tcno to min_user;

CREATE INDEX tc_from_no_tcno ON min.df_tcno
(
	tc_preffix ASC,
	tc_fr_no ASC
)
;

CREATE INDEX tc_to_no_tcno ON min.df_tcno
(
	tc_preffix ASC,
	tc_to_no ASC
)
;



CREATE TABLE min.tr_sale
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	sale_ix       		numeric(18,0) NOT NULL,
	co_ix 				numeric(18,0) not NULL references min.df_co(co_ix),
	sale_type     		varchar(20) NULL,
	pymnt_mode 			varchar(10),
	docno 			varchar(20) NOT NULL,
	docdt 			date NULL,
	agent_ix      		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	cust_ix       		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	cust_name     		varchar(50) NULL,
	cust_address  		varchar(200) NULL,
	cust_nationality      	varchar(50) NULL,
	cust_destination      	varchar(100) NULL,
	cust_tkt_no   		varchar(50) NULL,
	cust_journey_dt       	date NULL,
	cust_stay_prd 		varchar(20) NULL,
	pass_no       		varchar(20) NULL,
	pass_issu_dt  		date NULL,
	pass_issu_place       	varchar(50) NULL,
	pass_valid_upto       	date NULL,
	tot_examt_value       	numeric(15,2) NULL,
	ag_tot_comm_amt       	numeric(15,2) NULL,
	tot_amt       		numeric(15,2) NULL,
	cust_tot_comm_amt     	numeric(15,2) NULL,
	tds_perc						numeric(7,3) NULL,
	tds_amt				numeric(7,2) NULL,
	chq_details   		varchar(200) NULL,
	sale_exe_ix   		numeric(18,0) NULL REFERENCES min.df_sale_exe (sale_exe_ix),
	notes 			varchar(500) NULL,
	fa_ix 			numeric(18,0) NULL REFERENCES min.tr_fa (fa_ix),
	pb_ix 			numeric(18,0) NULL REFERENCES min.df_pb (pb_ix),
	adj_ix        		numeric(18,0) NULL,
	spons_org     		varchar(100) NULL,
	acyear_ix     		numeric(18,0) NOT NULL REFERENCES min.df_acyear (acyear_ix),
	chq_no        		varchar(20) NULL,
	dealer_ix     		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	PRIMARY KEY (sale_ix)
);

grant all on min.tr_sale to min_user;

ALTER TABLE min.tr_sale ADD UNIQUE ( docno, acyear_ix);

CREATE TABLE min.tr_sale_detl
(
	sale_detl_ix  		numeric(18,0) NOT NULL,
	sale_ix       		numeric(18,0) NOT NULL references min.tr_sale(sale_ix),
	slno  			numeric(5,0) NOT NULL,
	currency_ix   		numeric(18,0) not null references min.df_currency (currency_ix),
	tc_cn 			varchar(3) NULL not null,
	quota 			varchar(5) NULL,
	tc_preffix    		varchar(10) NULL,
	tc_fr_no      		numeric(20,0) NULL,
	tc_to_no      		numeric(20,0) NULL,
	tc_denomination       	numeric(10,2) NULL,
	tc_qnty       		numeric(10,2) NULL,
	rt_basis      		varchar(10) NULL,
	ag_comm_rt    		numeric(7,2) NULL,
	ag_comm_amt   		numeric(15,2) NULL,
	cust_comm_rt  		numeric(7,2) NULL,
	cust_comm_amt 		numeric(15,2) NULL,
	examt 			numeric(15,2) NULL,
	exrate_sale   		numeric(10,3) NULL,
	examt_value   		numeric(15,2) NULL,	
	tcno_ix       		numeric(18,0) NULL REFERENCES min.df_tcno (tcno_ix),
	PRIMARY KEY (sale_detl_ix)
);

grant all on min.tr_sale_detl to min_user;

CREATE INDEX tc_from_no_sale ON min.tr_sale_detl
(
	tc_preffix ASC,
	tc_fr_no ASC
)
;


CREATE TABLE min.tr_remit (
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	remit_ix      		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) not NULL references min.df_co (co_ix),
	acyear_ix		numeric(18,0) not null references min.df_acyear(acyear_ix),
	docno 			varchar(20) NULL,
	docdt 			date NULL,
	banker_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),
	dealer_ix			numeric(18,0) NULL references min.df_ac (ac_ix),
	tot_examt_value       	numeric(15,2) NULL,
	othr_amt      		numeric(10,2) NULL,
	tot_amt       		numeric(15,2) NULL,
	chq_detials   		varchar(200) NULL,
	chq_no				varchar(100) NULL,
	notes 			varchar(500) NULL,
	fa_ix 			numeric(18,0) NULL REFERENCES min.tr_fa (fa_ix),
	pb_ix 			numeric(18,0) NULL REFERENCES min.df_pb (pb_ix),
	adj_ix        		numeric(18,0) NULL,
	PRIMARY KEY (remit_ix)
) ;

grant all on min.tr_remit to min_user;

CREATE TABLE min.tr_remit_detl
(
	remit_detl_ix 		numeric(18,0) NOT NULL,
	remit_ix      		numeric(18,0) NOT NULL references min.tr_remit (remit_ix),
	slno  			numeric(5,0) NOT NULL,
	sale_detl_ix  		numeric(18,0) NULL references min.tr_sale_detl (sale_detl_ix),
	currency_ix   		numeric(18,0) NULL references min.df_currency (currency_ix),
	tc_cn 			varchar(3) not NULL,
	tc_preffix    		varchar(10) NULL,
	tc_fr_no      		numeric(20,0) NULL,
	tc_to_no      		numeric(20,0) NULL,
	tc_denomination       	numeric(7,2) NULL,
	tc_qnty       		numeric(7,2) NULL,
	examt 			numeric(15,2) NULL,
	exrate_remit  		numeric(8,3) NULL,
	examt_value   		numeric(15,2) NULL,
	PRIMARY KEY (remit_detl_ix)
);

grant all on min.tr_remit_detl to min_user;

CREATE TABLE min.tr_purch
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	purch_ix      		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) not NULL REFERENCES min.df_co (co_ix),
	purch_type    		varchar(20) NULL,
	pymnt_mode 			varchar(10),
	docno 			varchar(20) NOT NULL,
	docdt 			date NULL,
	agent_ix      		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	cust_ix       		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	cust_name     		varchar(50) NULL,
	cust_address  		varchar(200) NULL,
	cust_nationality      	varchar(50) NULL,
	pass_no       		varchar(20) NULL,
	pass_issu_dt  		date NULL,
	pass_issu_place       	varchar(50) NULL,
	pass_valid_upto       	date NULL,
	ag_tot_comm_amt       	numeric(15,2) NULL,
	cust_tot_comm_amt     	numeric(15,2) NULL,
	tot_examt_value       	numeric(15,2) NULL,
	tot_amt       		numeric(15,2) NULL,
	tds_perc						numeric(7,3) NULL,
	tds_amt				numeric(7,2) NULL,
	notes 			varchar(500) NULL,
	fa_ix 			numeric(18,0) NULL,
	pb_ix 			numeric(18,0) NULL,
	adj_ix        		numeric(18,0) NULL,
	chq_details   		varchar(200) NULL,
	chq_no        		varchar(20) NULL,
	acyear_ix     		numeric(18,0) NOT NULL REFERENCES min.df_acyear (acyear_ix),
	purch_exe_ix  		numeric(18,0) NULL REFERENCES min.df_sale_exe (sale_exe_ix),
	dealer_ix     		numeric(18,0) NULL REFERENCES min.df_ac (ac_ix),
	PRIMARY KEY (purch_ix)
);

grant all on min.tr_purch to min_user;

ALTER TABLE min.tr_purch ADD UNIQUE ( docno, acyear_ix);

CREATE TABLE min.tr_purch_detl
(
	purch_detl_ix 		numeric(18,0) NOT NULL,
	purch_ix      		numeric(18,0) NOT NULL REFERENCES min.tr_purch (purch_ix),
	slno  			numeric(5,0) NOT NULL,
	currency_ix   		numeric(18,0) NULL REFERENCES min.df_currency (currency_ix),
	tc_cn 			varchar(3) not NULL,
	tc_preffix    		varchar(10) NULL,
	tc_fr_no      		numeric(20,0) NULL,
	tc_to_no      		numeric(20,0) NULL,
	rt_basis      		varchar(10) NULL,
	ag_comm_rt    		numeric(7,2) NULL,
	ag_comm_amt   		numeric(15,2) NULL,
	cust_comm_rt  		numeric(7,2) NULL,
	cust_comm_amt 		numeric(15,2) NULL,
	tc_denomination       	numeric(7,2) NULL,
	tc_qnty       		numeric(7,2) NULL,
	examt 			numeric(15,2) NULL,
	exrate_purch  		numeric(8,3) NULL,
	examt_value   		numeric(15,2) NULL,	
	surd_qnty     		numeric(18,0) NULL,
	notes					varchar(200) null,
	bank_ac_ix 			numeric(18,0) 
							references min.df_ac(ac_ix),
	PRIMARY KEY (purch_detl_ix)
) ;

grant all on min.tr_purch_detl to min_user;

CREATE INDEX tr_to_no_purc ON min.tr_purch_detl
(
	tc_preffix ASC,
	tc_to_no ASC
);
CREATE INDEX tc_from_no_purc ON min.tr_purch_detl
(
	tc_preffix ASC,
	tc_fr_no ASC
);



CREATE TABLE min.tr_surdr
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	surdr_ix      		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) not NULL references min.df_co (co_ix),
	acyear_ix		numeric(18,0) not null references min.df_acyear(acyear_ix),
	docno 			varchar(20) NULL,
	docdt 			date NULL,
	dealer_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),
   bank_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),
	tot_examt_value       	numeric(15,2) NULL,
	othr_amt      		numeric(10,2) NULL,
	tot_amt       		numeric(15,2) NULL,
	chq_detials   		varchar(200) NULL,
   chq_no			   varchar(100) NULL,
	notes 			varchar(500) NULL,
	fa_ix 			numeric(18,0) NULL references min.tr_fa(fa_ix),
	pb_ix 			numeric(18,0) NULL references min.df_pb(pb_ix),
	adj_ix        		numeric(18,0) NULL,
	PRIMARY KEY (surdr_ix)
);

grant all on min.tr_surdr to min_user;

CREATE TABLE min.tr_surdr_detl
(
	surdr_detl_ix 		numeric(18,0) NOT NULL,
	surdr_ix      		numeric(18,0) NOT NULL references min.tr_surdr (surdr_ix),
	slno  			numeric(5,0) NOT NULL,
	purch_detl_ix 		numeric(18,0) NULL references min.tr_purch_detl (purch_detl_ix),
	currency_ix   		numeric(18,0) NULL references min.df_currency (currency_ix),
	tc_cn 			varchar(3) not NULL,
	tc_preffix    		varchar(10) NULL,
	tc_fr_no      		numeric(20) NULL,
	tc_to_no      		numeric(20) NULL,
	tc_denomination       	numeric(7,2) NULL,
	tc_qnty       		numeric(7,2) NULL,
	examt 			numeric(15,2) NULL,
	exrate_surdr  		numeric(8,3) NULL,
	examt_value   		numeric(15,2) NULL,
	PRIMARY KEY (surdr_detl_ix)
);

grant all on min.tr_surdr_detl to min_user;

drop table min.ti_cn_value ;

CREATE TABLE min.ti_cn_value
(
	cn_value_ix 		numeric(18,0) NOT NULL,
	purch_detl_ix     numeric(18,0) NOT NULL ,
	sale_detl_ix    	numeric(18,0) NOT NULL ,		
	examt 				numeric(15,2) NULL,
	exrate				numeric(8,3)  NULL,
	examt_value			numeric(15,2) NULL,
	sale_dt				date,
	sale_docno			varchar(20),
	purch_dt				date,
	purch_docno			varchar(20),
	co_ix					numeric(18,0) NOT NULL references min.df_co (co_ix),
	currency_ix			numeric(18,0) NOT NULL references min.df_currency (currency_ix),
	method				varchar(10)   null,
	PRIMARY KEY (cn_value_ix)
) ;

grant all on min.ti_cn_value to min_user;

create index purch_detl_ix on min.ti_cn_value(purch_detl_ix);

create index sale_detl_ix on min.ti_cn_value(sale_detl_ix);

CREATE TABLE min.tr_chq_ret
(
	min_uid       		varchar(50) NOT NULL DEFAULT current user,
	min_mid       		varchar(50) NULL,
	min_stat      		varchar(50) NULL,
	chq_ret_ix    		numeric(18,0) NOT NULL,
	co_ix 			numeric(18,0) not NULL references min.df_co (co_ix),
	acyear_ix		numeric(18,0) not null references min.df_acyear(acyear_ix),
	docno 			varchar(20) NULL,
	docdt 			date NULL,
	cust_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),
   bank_ix     		numeric(18,0) NULL references min.df_ac (ac_ix),	
	tot_amt       		numeric(15,2) NULL,
	chq_detials   		varchar(200) NULL,
   chq_no			   varchar(100) NULL,	
	fa_ix 			numeric(18,0) NULL references min.tr_fa(fa_ix),
	pb_ix 			numeric(18,0) NULL references min.df_pb(pb_ix),
	notes 			varchar(500) NULL,
	PRIMARY KEY (chq_ret_ix)
);

grant all on min.tr_chq_ret to min_user;

CREATE TABLE min.tr_chq_ret_detl
(
	chq_ret_detl_ix 		numeric(18,0) NOT NULL,
	chq_ret_ix      		numeric(18,0) NOT NULL references min.tr_chq_ret (chq_ret_ix),
	slno  					numeric(5,0) NOT NULL,
	sale_ix 					numeric(18,0) NULL references min.tr_sale (sale_ix),		
	amt   					numeric(15,2) NULL,
	PRIMARY KEY (chq_ret_detl_ix)
);

grant all on min.tr_chq_ret_detl to min_user;


