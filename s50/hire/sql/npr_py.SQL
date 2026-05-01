

drop table	min.df_py_prd		;

create table	min.df_py_prd						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	prd_ix						numeric(18,0)	not null								,
	prd_title					varchar(50)		not null								,
	prd_fr_dt					date														,
	prd_to_dt					date 														,
	prd_no_days					numeric(5,2)	not null								,
 	primary key (prd_ix)			
);

grant all on min.df_py_prd	to min_user		;	


drop table	min.df_py_codept		;

create table	min.df_py_codept						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	codept_ix					numeric(18,0) 	not null								,
	codept_cd					varchar(15)												,
	codept_title				varchar(50)		not null								,
	co_ix							numeric(18,0)											,
	co_epf_no					varchar(50)												,
	empe_epf_ded_rate			numeric(12,2)	not null								,
	empe_epf_max_amt			numeric(12,2)	not null								,
	empr_epf_ded_rate			numeric(12,2)	not null								,
	empr_epf_max_amt			numeric(12,2)	not null								,
	empe_lwf_amt				numeric(12,2)	not null								,
	empr_lwf_amt				numeric(12,2)	not null								,
	co_fpf_no					varchar(50)												,
	empe_fpf_ded_rate			numeric(12,2)	not null								,
	empe_fpf_max_amt			numeric(12,2)	not null								,
	empr_fpf_ded_rate			numeric(12,2)	not null								,
	empr_fpf_max_amt			numeric(12,2)	not null								,
	co_ppf_no					varchar(50)												,
	empe_ppf_ded_rate			numeric(12,2)	not null								,
	empe_ppf_max_amt			numeric(12,2)	not null								,
	empr_ppf_ded_rate			numeric(12,2)	not null								,
	empr_ppf_max_amt			numeric(12,2)	not null								,
	co_esi_no					varchar(50)												,
	empe_esi_ded_rate			numeric(12,2)	not null								,
	empe_esi_max_amt			numeric(12,2)	not null								,
	empr_esi_ded_rate			numeric(12,2)	not null								,
	empr_esi_max_amt			numeric(12,2)	not null								,
	co_it_tds_no				varchar(50)												,
	co_ptax_enr_no				varchar(50)												,
	co_ptax_reg_no				varchar(50)												,
	epf_adm_chrg_rate			numeric(12,2)	not null								,
	epf_adm_chrg_max_amt 	numeric(12,2)	not null								,
	edli_rate 					numeric(12,2)	not null								,
	edli_rate_max_amt			numeric(12,2)	not null								,
	edli_adm_chrg_rate		numeric(12,2)	not null								,
	edli_adm_chrg_max_amt	numeric(12,2)	not null								,
	comp_1_title				varchar(30)												,
	comp_2_title				varchar(30)												,
	comp_3_title				varchar(30)												,
	comp_4_title				varchar(30)												,
	comp_5_title				varchar(30)												,
	comp_6_title				varchar(30)												,
	comp_7_title				varchar(30)												,
	comp_8_title				varchar(30)												,
	comp_9_title				varchar(30)												,
	primary key (codept_ix)			
);

grant all on min.df_py_codept	to min_user		;	


drop table	min.df_py_emp		;

create table	min.df_py_emp						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	emp_ix						numeric(18,0)	not null								,
	codept_ix					numeric(18,0)	not null								,
	emp_cd						varchar(15)												,
	emp_full_name				varchar(90)		not null								,
	emp_fname 					varchar(30)		not null								,
	emp_mname					varchar(30)												,
	emp_lname					varchar(30)												,
	fathr_husb_name			varchar(90) 											,
	nominee_name				varchar(90) 											,
	addr							varchar(500) 											,
	mari_status					varchar(10) 											,
	sex							varchar(10)												,
	edu_qual						varchar(200)											,
	dt_of_birth					date 														,
	prev_empl					varchar(500) 											,
	experience					varchar(200)											,
	dt_of_join					date 														,
	dt_of_ter 					date 														,
	desig 						varchar(50) 											,
	epf_ded_flg					varchar(3)												,
	lwf_ded_flg					varchar(3)												,
	epf_reg_no					varchar(50)												,
	fpf_ded_flg					varchar(3)												,
	fpf_reg_no					varchar(50) 											,
	ppf_ded_flg					varchar(3) 												,
	ppf_reg_no					varchar(50) 											,
	esi_ded_flg					varchar(3)												,
	esi_reg_no 					varchar(50)												,
	ptax_ded_flg				varchar(3)												,
	ptax_reg_no					varchar(50)												,
	itax_ded_flg				varchar(3)												,
	itax_pa_no					varchar(50) 											,
	ac_ix 						numeric(18,0)											,
	comp_1_rate					numeric(12,2)	not null								,
	comp_2_rate					numeric(12,2)	not null								,
	comp_3_rate					numeric(12,2)	not null								,
	comp_4_rate					numeric(12,2)	not null								,
	comp_5_rate					numeric(12,2)	not null								,
   comp_6_rate					numeric(12,2) 											,
	comp_7_rate					numeric(12,2) 											,
	comp_8_rate					numeric(12,2) 											,
	comp_9_rate					numeric(12,2) 											,
	othrs_rate					numeric(12,2)	not null								,
	othrs_part					varchar(200) 											,
	emp_dept_ix					numeric(18,0) 											,
	dt_of_traing 				date 														,
	ext_of_traing 				date 														,
	dt_of_probation 			date 														,
	ext_of_probation 			date 														,
	dt_of_confermation		date 														,
	blood_group					varchar(10)												,
	emp_type						varchar(3)												,
	primary key (emp_ix)			
);

grant all on min.df_py_emp	to min_user		;	


drop table	min.df_py_leave		;

create table	min.df_py_leave						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	leave_ix						numeric(18,0)	not null								,
	emp_ix 						numeric(18,0)	not null								,
	codept_ix					numeric(18,0)	not null								,
	from_dt						date				not null								,
	pl_bal						numeric(5,2)	not null								,
	cl_bal						numeric(5,2)	not null								,
	sl_bal						numeric(5,2)	not null								,
	ml_bal						numeric(5,2)	not null								,
	valid_upto					date 														,
 	primary key (leave_ix)			
);

grant all on min.df_py_leave	to min_user		;	

create unique index	leave_emp_frdt	
on	min.df_py_leave	( emp_ix, from_dt ) ;


drop table	min.tr_py_att		;

create table	min.tr_py_att						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	att_ix						numeric(18,0)	not null								,
	emp_ix						numeric(18,0)	not null								,
	prd_ix						numeric(18,0)	not null								,
	reg_att						numeric(5,2)	not null								,
	reg_pl						numeric(5,2)	not null								,
	reg_cl						numeric(5,2)	not null								,
	reg_sl						numeric(5,2)	not null								,
	reg_ot						numeric(6,2) 	not null								,
	reg_ml 						numeric(5,2)	not null								,
	reg_lwop						numeric(5,2)	not null								,
	unauth_abs 					numeric(5,2)	not null								,
	oth_adj 						numeric(6,2)	not null								,
	it_ded						numeric(6,2)	not null								,
 	primary key (att_ix)			
);

grant all on min.tr_py_att	to min_user		;	


drop table	min.tr_py_adv		;

create table	min.tr_py_adv						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	adv_ix						numeric(18,0)	not null								,
	emp_ix						numeric(18,0)	not null								,
	codept_ix					numeric(18,0)	not null								,
	adv_dt						date														,
	adv_amt						numeric(12,2) 											,
	adv_inst_amt				numeric(12,2)	not null								,
	narration					varchar(2000) 											,
	notes 						varchar(500) 											,
	co_ix							numeric(18,0) 											,
	site_ix 						numeric(18,0) 											,
	pb_ix 						numeric(18,0) 											,
	fa_ix 						numeric(18,0) 											,
	emp_ac_ix 					numeric(18,0) 											,
	cr_ac_ix 					numeric(18,0) 											,
	cq_no 						varchar(20) 											,
	ref_no 						varchar(15) 											,
 	primary key (adv_ix)			
);

grant all on min.tr_py_adv	to min_user		;	


drop table	min.ti_py_pay		;

create table	min.ti_py_pay						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	pc_ix 						numeric(18,0)	not null								,
	emp_ix						numeric(18,0)	not null								,
	prd_ix						numeric(18,0)	not null								,
	att_ix						numeric(18,0)	not null								,
	codept_ix					numeric(18,0)	not null								,
	comp_1_ba					numeric(12,2) 											,
	comp_1_rate 				numeric(12,2) 											,
	comp_1_amt 					numeric(12,2) 											,
	comp_2_ba 					numeric(12,2) 											,
	comp_2_rate					numeric(12,2) 											,
	comp_2_amt 					numeric(12,2) 											,
	comp_3_ba 					numeric(12,2) 											,
	comp_3_rate 				numeric(12,2) 											,
	comp_3_amt 					numeric(12,2) 											,
	comp_4_ba 					numeric(12,2) 											,
	comp_4_rate 				numeric(12,2) 											,
	comp_4_amt					numeric(12,2) 											,
	comp_5_ba 					numeric(12,2) 											,
	comp_5_rate 				numeric(12,2) 											,
	comp_5_amt 					numeric(12,2) 											,
	comp_6_ba					numeric(12,2) 											,
	comp_6_rate					numeric(12,2)											,
	comp_6_amt					numeric(12,2) 											,
	comp_7_ba					numeric(12,2) 											,
	comp_7_rate 				numeric(12,2) 											,
	comp_7_amt					numeric(12,2) 											,
	comp_8_ba					numeric(12,2) 											,
	comp_8_rate					numeric(12,2) 											,
	comp_8_amt 					numeric(12,2) 											,
	comp_9_ba					numeric(12,2) 											,
	comp_9_rate					numeric(12,2) 											,
	comp_9_amt 					numeric(12,2)											,	
	othrs_ba						numeric(12,2) 											,
	othrs_rate 					numeric(12,2) 											,
	othrs_amt 					numeric(12,2) 											,
	ptax_ba 						numeric(12,2) 											,
	ptax_amt 					numeric(12,2) 											,
	itax_ba						numeric(12,2) 											,
	itax_amt 					numeric(12,2) 											,
	empe_epf_ba					numeric(12,2)											,
	empe_epf_rate 				numeric(12,2) 											,
	empe_epf_amt 				numeric(12,2) 											,
	empr_epf_ba					numeric(12,2) 											,
	empr_epf_rate				numeric(12,2) 											,
	empr_epf_amt				numeric(12,2)											,
	empe_fpf_ba					numeric(12,2)											,
	empe_fpf_rate 				numeric(12,2) 											,
	empe_fpf_amt				numeric(12,2)											,
	empr_fpf_ba 				numeric(12,2) 											,
	empr_fpf_rate 				numeric(12,2)											,
	empr_fpf_amt				numeric(12,2) 											,
	empe_ppf_ba 				numeric(12,2) 											,
	empe_ppf_rate				numeric(12,2) 											,
	empe_ppf_amt				numeric(12,2) 											,
	empr_ppf_ba 				numeric(12,2) 											,
	empr_ppf_rate 				numeric(12,2) 											,
	empr_ppf_amt 				numeric(12,2) 											,
	empe_esi_ba 				numeric(12,2) 											,
	empe_esi_rate 				numeric(12,2) 											,
	empe_esi_amt 				numeric(12,2) 											,
	empr_esi_ba					numeric(12,2) 											,
	empr_esi_rate				numeric(12,2) 											,
	empr_esi_amt 				numeric(12,2) 											,
	emp_tot_earn				numeric(12,2) 											,
	emp_tot_ded 				numeric(12,2) 											,
	emp_tot_pay 				numeric(12,2) 											,
	oth_adj	 					numeric(12,2) 											,
	adv_ded 						numeric(12,2) 											,
	emp_net_pay 				numeric(12,2) 											,
	mode_of_pay 				varchar(10) 											,
	cheque_no					varchar(20) 											,
	amount						numeric(12,2) 											,
	ch_date						date 														,
	is_bank_br 					varchar(50) 											,
	emp_lwf_amt 				numeric(12,2) 											,
	empr_lwf_amt 				numeric(12,2)											,
	fa_ix 						numeric(18,0) 											,
	pmnt_ac_ix					numeric(18,0) 											,
	pb_ix_2 						numeric(18,0)											,
	fa_ix_2 						numeric(18,0) 											,
	pmnt_ac_ix_2 				numeric(18,0) 											,
	mode_of_pay_2 				varchar(10) 											,
	cheque_no_2					varchar(20) 											,
	amount_2						numeric(12,2) 											,
	ch_date_2 					date														,
	primary key (pc_ix)			
);

grant all on min.ti_py_pay	to min_user		;	


drop table	min.ti_py_advadj		;

create table	min.ti_py_advadj						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	advadj_ix					numeric(18,0)	not null								,
	emp_ix						numeric(18,0)	not null								,
	adv_ix						numeric(18,0)	not null								,
	pc_ix							numeric(18,0)	not null								,
	prd_ix						numeric(18,0)	not null								,
	codept_ix 					numeric(18,0)	not null								,
	advadj_dt					date 														,
	advadj_amt 					numeric(12,2) 											,
	co_ix 						numeric(18,0) 											,
	site_ix 						numeric(18,0) 											,
	pb_ix 						numeric(18,0) 											,
	fa_ix 						numeric(18,0) 											,
	emp_ac_ix 					numeric(18,0) 											,
	dr_ac_ix 					numeric(18,0) 											,
 	primary key (advadj_ix)			
);

grant all on min.ti_py_advadj	to min_user		;	


drop table	min.ti_py_paysum		;

create table	min.ti_py_paysum						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	paysum_ix					numeric(18,0)	not null								,
	prd_ix						numeric(18,0)	not null								,
	codept_ix					numeric(18,0)	not null								,
	epf_adm_chrg_ba			numeric(12,2)	not null								,
	epf_adm_chrg_rate			numeric(12,2)	not null								,
	epf_adm_chrg_amt			numeric(12,2)	not null								,
	edli_ba						numeric(12,2)	not null								,
	edli_rate					numeric(12,2)	not null								,
	edli_rate_amt				numeric(12,2)	not null								,
	edli_adm_chrg_ba			numeric(12,2)	not null								,
	edli_adm_chrg_rate		numeric(12,2)	not null								,
	edli_adm_chrg_amt			numeric(12,2)	not null								,
	co_ix							numeric(18,0)											,
	comp_1_amt					numeric(12,2)											,
	comp_2_amt					numeric(12,2) 											,
	comp_3_amt 					numeric(12,2) 											,
	comp_4_amt 					numeric(12,2) 											,
	comp_5_amt 					numeric(12,2) 											,
	comp_6_amt					numeric(12,2)											,
	comp_7_amt					numeric(12,2) 											,
	comp_8_amt 					numeric(12,2) 											,
	comp_9_amt 					numeric(12,2) 											,
	othrs_amt 					numeric(12,2) 											,
	ptax_amt						numeric(12,2) 											,
	itax_amt						numeric(12,2) 											,
	empe_epf_amt				numeric(12,2) 											,
	empr_epf_amt				numeric(12,2)											,
	empe_fpf_amt 				numeric(12,2) 											,
	empr_fpf_amt				numeric(12,2) 											,
	empe_ppf_amt				numeric(12,2) 											,
	empr_ppf_amt				numeric(12,2) 											,
	empe_esi_amt				numeric(12,2) 											,
	empr_esi_amt				numeric(12,2) 											,
	emp_tot_earn				numeric(12,2) 											,
	emp_tot_ded					numeric(12,2) 											,
	emp_tot_pay 				numeric(12,2) 											,
	oth_adj 						numeric(12,2) 											,
	adv_ded 						numeric(12,2) 											,
	emp_net_pay 				numeric(12,2)											,
	emp_lwf_amt					numeric(12,2) 											,
	empr_lwf_amt 				numeric(12,2) 											,
	fa_ix 						numeric(18,0)											,
 	primary key (paysum_ix)			
);

grant all on min.ti_py_paysum	to min_user		;	


drop table	min.ti_py_paysum_co		;

create table	min.ti_py_paysum_co						
(	
	min_uid						varchar(50)		not null	default current user	,
	min_mid						varchar(50)												,
	min_stat						varchar(50)												,
	paysum_co_ix				numeric(18,0)	not null								,
	prd_ix						numeric(18,0)	not null								,
	co_ix							numeric(18,0)	not null								,
	epf_adm_chrg_ba			numeric(12,2)	not null								,
	epf_adm_chrg_rate			numeric(12,2)	not null								,
	epf_adm_chrg_amt			numeric(12,2)	not null								,
	edli_ba						numeric(12,2)	not null								,
	edli_rate					numeric(12,2)	not null								,
	edli_rate_amt				numeric(12,2)	not null								,
	edli_adm_chrg_ba			numeric(12,2)	not null								,
	edli_adm_chrg_rate		numeric(12,2)	not null								,
	edli_adm_chrg_amt			numeric(12,2) 	not null								,
 	primary key (paysum_co_ix)			
);

grant all on min.ti_py_paysum_co	to min_user		;	



 
//////////Foreign Key


alter table	 min.df_py_codept	
	add foreign key codept_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;



alter table	 min.df_py_emp	
	add foreign key emp_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;



alter table	 min.df_py_leave	
	add foreign key leave_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.df_py_leave	
	add foreign key leave_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;



alter table	 min.tr_py_att	
	add foreign key leave_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.tr_py_att	
	add foreign key leave_prd_fk (prd_ix)	
		references min.df_py_prd (prd_ix)			
			on delete restrict	;



alter table	 min.tr_py_adv	
	add foreign key adv_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.tr_py_adv	
	add foreign key adv_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;



alter table	 min.ti_py_pay	
	add foreign key pay_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.ti_py_pay	
	add foreign key pay_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;

alter table	 min.ti_py_pay	
	add foreign key pay_prd_fk (prd_ix)	
		references min.df_py_prd (prd_ix)			
			on delete restrict	;

alter table	 min.ti_py_pay	
	add foreign key pay_att_fk (att_ix)	
		references min.tr_py_att (att_ix)			
			on delete restrict	;

 
 
alter table	 min.ti_py_advadj	
	add foreign key advadj_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.ti_py_advadj	
	add foreign key advadj_adv_fk (adv_ix)	
		references min.tr_py_adv (adv_ix)			
			on delete restrict	;

alter table	 min.ti_py_advadj	
	add foreign key advadj_pay_fk (pc_ix)	
		references min.ti_py_pay (pc_ix)			
			on delete restrict	;

alter table	 min.ti_py_advadj	
	add foreign key advadj_prd_fk (prd_ix)	
		references min.df_py_prd (prd_ix)			
			on delete restrict	;

alter table	 min.ti_py_advadj	
	add foreign key advadj_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;


 
alter table	 min.ti_py_paysum	
	add foreign key paysum_prd_fk (prd_ix)	
		references min.df_py_prd (prd_ix)			
			on delete restrict	;

alter table	 min.ti_py_paysum	
	add foreign key paysum_cdt_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;



alter table	 min.ti_py_paysum_co	
	add foreign key paysumco_prd_fk (prd_ix)	
		references min.df_py_prd (prd_ix)			
			on delete restrict	;

alter table	 min.ti_py_paysum_co	
	add foreign key paysumco_co_fk (co_ix)	
		references min.df_co (co_ix)			
			on delete restrict	;
