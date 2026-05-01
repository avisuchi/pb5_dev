drop table "minold"."xf_achd";

drop table "minold"."xf_cmas";

drop table "minold"."xf_co";

drop table "minold"."xf_pb";

drop table "minold"."xf_fvch";

drop table "minold"."xf_fvch_detl";

drop table "minold"."xf_hire";

drop table "minold"."xf_hire_cust";

drop table "minold"."xf_hire_rp";

drop table "minold"."xf_hrtr";

drop table "minold"."xf_hrtr_rp" ;

drop table "minold"."xf_inex";

drop table "minold"."xf_pend";

drop table "minold"."xf_stage";

drop table "minold"."xf_pend_stage"

drop table "minold"."xf_vmas";

//Ac Head Info

create table "minold"."xf_achd"
	(co_code varchar(10),
	 gl_code varchar(10),
	 sl_code varchar(10),
	 name    varchar(30),
	 add_1	 varchar(30),
	 add_2	 varchar(30),
	 add_3	 varchar(30),
	 add_4	 varchar(30) 	  
	);
grant all on "minold"."xf_achd" to min_user;

//customer master

create table "minold"."xf_cmas"
	(code 		 varchar(10),
	 name    	 varchar(30),
	 off_add_1	 varchar(30),
	 off_add_2	 varchar(30),
	 off_add_3	 varchar(30),
	 res_add_1	 varchar(30),
	 res_add_2	 varchar(30),
	 res_add_3	 varchar(30), 
	 area_code	 varchar(10)	  
	);
grant all on "minold"."xf_cmas" to min_user;


//co Info
create table "minold"."xf_co"
	(co_code varchar(10),
	 name    varchar(30),
	 add_1	 varchar(30),
	 add_2	 varchar(30),
	 add_3	 varchar(30),
	 itpan	 varchar(30) 	  
	);
grant all on "minold"."xf_co" to min_user;


//pb Info
create table "minold"."xf_pb"
	(co_code varchar(10),
	 pb_code varchar(10),
	 name    varchar(30),
	 pb_type varchar(10),
	 ac_code varchar(10)	  
	);
grant all on "minold"."xf_pb" to min_user;



//FA Voucher
create table "minold"."xf_fvch"
	(co_code 	varchar(10),
	 rec_type 	varchar(10),
	 pb_code 	varchar(10),
	 fa_date	date,
	 doc_no		varchar(10),
	 key_ext	numeric(18,0),
	 ac_gl_code	varchar(10),
	 ac_sl_code	varchar(10),
  	 amt_post	numeric(15,2),
	 narration	varchar(100),
	 item_rec	varchar(10)
	);
grant all on "minold"."xf_fvch" to min_user;

// for fa detl

//drop table "minold"."xf_fvch_detl";

create table "minold"."xf_fvch_detl"
	(co_code 	varchar(10),
	 rec_type 	varchar(10),
	 pb_code 	varchar(10),
	 fa_date	date,
	 doc_no		varchar(10),
	 key_ext	numeric(18,0),
	 ac_gl_code	varchar(10),
	 ac_sl_code	varchar(10),
  	 amt_post	numeric(15,2),
	 narration	varchar(100),
	 item_rec	varchar(10),
	 fa_ix		numeric(18,0),
	 fa_detl_ix	numeric(18,0),
	 pb_ix		numeric(18,0),
	 ac_ix		numeric(18,0),
	 inex_ix	numeric(18,0),
	 hire_ix	numeric(18,0),
	 hire_adj_id numeric(18,0),	 
	 slno	    numeric(5,0),
	 trans_code varchar(10)	
	);

grant all on "minold"."xf_fvch_detl" to min_user;

//Purch master

create table "minold"."xf_hire"
	(co_code	varchar(10),
	 hire_no	varchar(10),
	 hire_code1 	varchar(10),
	 hire_code2 	varchar(10),
	 hire_intr 	varchar(10),
	 hire_gaur1 	varchar(10),
	 hire_gaur2 	varchar(10),
	 hire_gaur3 	varchar(10),
	 veh_code 	varchar(10),
	 veh_no		varchar(10),
	 eng_no		varchar(10),
	 chas_no	varchar(10),
	 ins_with	varchar(10),
	 model		varchar(10),
	 del_cd		varchar(10),
	 dd_rem		varchar(10),
	 od_note	varchar(10),
	 bank_1		numeric(15,2),
	 bank_rest	numeric(15,2),
	 prnc		numeric(15,2),
	 hire_date	date,
	 hire_type	varchar(10),
	 hire_num	numeric(18,0),
	 tot_rec	numeric(15,2),
	 tot_pay	numeric(15,2),
	 agr_date	date,
	 hire_stat	varchar(10),
	 hire_flg	varchar(10),
	 ins_amt	numeric(15,2),
	 int_amt	numeric(15,2),
	 short_rec	varchar(50),
	 long_rec	varchar(500)
	);

grant all on "minold"."xf_hire" to min_user;

create table "minold"."xf_hire_cust"
(	hire_cust_detl_ix		numeric(18,0),
	hire_ix					numeric(18,0),
	slno						numeric(5,0),						
	cust_ix					numeric(18,0),
	cust_type				varchar(10)
	
);

grant all on "minold"."xf_hire_cust" to min_user;

//hire receivable,payable 

//drop table "minold"."xf_hire_rp" ;

create table "minold"."xf_hire_rp"
	(co_code	varchar(10),
	 pb_code	varchar(10),
	 rcv_date	date,
	 doc_no		varchar(10),
	 key_ext	numeric(18,0),
	 slno		numeric(18,0),
	 hire_no	varchar(10),
	 exp_code	varchar(10),
	 tran_code	varchar(10),
	 amt		numeric(15,2),
	 part		varchar(10),
	 hrtr_ix	numeric(18,0),
	 hire_ix	numeric(18,0),
	 inex_ix	numeric(18,0),
	 hire_adj_id	numeric(18,0)
	);

grant all on "minold"."xf_hire_rp" to min_user;




//instalment receivable,payable,received,paid

//drop table"minold"."xf_hrtr";

create table "minold"."xf_hrtr"
	(co_code	varchar(10),
	 pb_code	varchar(10),
	 rcv_date	date,
	 doc_no		varchar(10),
	 key_ext	numeric(18,0),
	 slno		numeric(18,0),
	 hire_no	varchar(10),
	 exp_code	varchar(10),
	 tran_code	varchar(10),
	 amt		numeric(15,2),
	 part		varchar(10)
	);

grant all on "minold"."xf_hrtr" to min_user;

// received , paid

//drop table "minold"."xf_hrtr_rp";


create table "minold"."xf_hrtr_rp"
	(co_code	varchar(10),
	 pb_code	varchar(10),
	 rcv_date	date,
	 doc_no		varchar(10),
	 key_ext	numeric(18,0),
	 slno		numeric(18,0),
	 hire_no	varchar(10),
	 exp_code	varchar(10),
	 tran_code	varchar(10),
	 amt		numeric(15,2),
	 part		varchar(10),
	 hrtr_ix	numeric(18,0),
	 hire_ix	numeric(18,0),
	 inex_ix	numeric(18,0),
	 hire_adj_id	numeric(18,0)
	);

grant all on "minold"."xf_hrtr_rp" to min_user;



//Type of rcv/pay

create table "minold"."xf_inex"
	(code 		 varchar(10),
	 title    	 varchar(30),
	 use_hire_chgs	 varchar(10),
	 use_tot_rec	 varchar(10),
	 use_hire_ac	 varchar(10),
	 use_fa_ac_code	 varchar(10) 
	);
grant all on "minold"."xf_inex" to min_user;


//Pending Suit
//drop table "minold"."xf_pend";

create table "minold"."xf_pend"
	(co_code	 varchar(10),
	 pend_code 	 varchar(10),
	 suit_date	 varchar(8),
	 rec_date	 varchar(8),
	 repr_name1	 varchar(50),
	 repr_name2	 varchar(50),
	 pend_part1	 varchar(50),
	 pend_part2	 varchar(50),
	 pend_part3	 varchar(50),
	 pend_conf	 varchar(10),
	 pend_setl	 varchar(10),
	 pend_sol_name	 varchar(30),
	 stage1		 varchar(10),
	 stage2		 varchar(10),
	 stage3		 varchar(10),
 	 stage4		 varchar(10),
	 stage5		 varchar(10),
	 stage6		 varchar(10),
	 stage7		 varchar(10),
	 stage8		 varchar(10),
	 stage9		 varchar(10)
	);
grant all on "minold"."xf_pend" to min_user;

create table "minold"."xf_pend_stage"
(	pend_detl_ix		numeric(18,0),
	pend_ix					numeric(18,0),
	slno						numeric(5,0),						
	stage_ix					numeric(18,0),
	stage_stat				varchar(10)
	
);

grant all on "minold"."xf_pend_stage" to min_user;




//Stage Info

create table "minold"."xf_stage"
	(code 		 varchar(10),
	 title    	 varchar(50)	 
	);
grant all on "minold"."xf_stage" to min_user;

//Vehicle Type Info

create table "minold"."xf_vmas"
	(code 		 varchar(10),
	 title    	 varchar(50)	 
	);
grant all on "minold"."xf_vmas" to min_user;













	 
















