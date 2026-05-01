-- Processing Period
create table df_gnb_py_prd
( min_uid       number       default UID,
  min_udt    	date	     DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  prd_ix	number(18,0) constraint df_gnb_py_prd_PK primary key,
  prd_title	varchar2(50) not null,
  prd_fr_dt	date,
  prd_to_dt	date,
  prd_no_days	number(5,2)  not null,
  prd_worker_days	numeric(2,0)
	
)
/
drop public synonym df_py_prd
/
create public synonym df_py_prd for df_gnb_py_prd
/
grant all on df_py_prd to min_user
/
--
--  codept, rates / constants applicable to all employees and co are
--  kept here, empe = employee, empr = employer 
--
create table df_gnb_py_codept
( min_uid    	number		default UID,
  min_udt    	date  		DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  codept_ix	number(18,0)	constraint df_gnb_py_codept_PK primary key,
  codept_cd	char(15)        constraint df_gnb_py_codept_UC1 
				check( codept_cd = upper( codept_cd ) ),
  codept_title	varchar2(50)	not null,
  co_ix		number(18,0)	constraint df_gnb_py_codept_F1 
                               	references df_co( co_ix ),
  co_epf_no             varchar2(50),
  empe_epf_ded_rate	number(12,2) not null,  
  empe_epf_max_amt      number(12,2) not null,
  empr_epf_ded_rate	number(12,2) not null,
  empr_epf_max_amt      number(12,2) not null,
  empe_lwf_amt          number(12,2) not null,
  empr_lwf_amt          number(12,2) not null,
  co_Fpf_no             varchar2(50),
  empe_fpf_ded_rate	number(12,2) not null,
  empe_fpf_max_amt      number(12,2) not null,
  empr_fpf_ded_rate	number(12,2) not null,
  empr_fpf_max_amt      number(12,2) not null,
  co_Ppf_no             varchar2(50),
  empe_ppf_ded_rate	number(12,2) not null,
  empe_ppf_max_amt      number(12,2) not null,
  empr_ppf_ded_rate	number(12,2) not null,
  empr_ppf_max_amt      number(12,2) not null,
  co_esi_no             varchar2(50),
  empe_esi_ded_rate	number(12,2) not null,  
  empe_esi_max_amt      number(12,2) not null,
  empr_esi_ded_rate	number(12,2) not null,
  empr_esi_max_amt      number(12,2) not null,
  co_it_tds_no          varchar2(50),
  co_ptax_enr_no        varchar2(50),
  co_ptax_reg_no        varchar2(50),
  epf_adm_chrg_rate	number(12,2) not null,
  epf_adm_chrg_max_amt  number(12,2) not null,
  edli_rate			number(12,2) not null,
  edli_rate_max_amt     number(12,2) not null,
  edli_adm_chrg_rate	number(12,2) not null,
  edli_adm_chrg_max_amt number(12,2) not null,
  rates_type				char(1)

)

/
drop public synonym df_py_codept
/
create public synonym df_py_codept for df_gnb_py_codept
/
grant all on df_py_codept to min_user
/
--
--  Employee static information & rates
--  create two entry programs, one usual, one tabular for rates update
create table df_gnb_py_emp
( min_uid    		number	      default UID,
  min_udt    		date	      DEFAULT sysdate,
  min_mid    		varchar2(50),
  min_stat   		varchar2(50),
  emp_ix		number(18,0)  constraint df_gnb_py_emp_PK primary key,
  codept_ix		number(18,0)  not null constraint df_gnb_py_emp_F1 
                                	references df_gnb_py_codept( codept_ix ),
  emp_cd		char(15)	constraint df_gnb_py_emp_uc1 
					check( emp_cd = upper( emp_cd ) ),
  emp_full_name		varchar2(90)	not null,
  emp_fname		varchar2(30)	not null,
  emp_mname		varchar2(30),
  emp_lname		varchar2(30),
  fathr_husb_name	varchar2(90),
  nominee_name		varchar2(90),
  addr			varchar2(500),
  mari_status		varchar2(10),
  sex			varchar2(10),
  edu_qual		varchar2(200),
  dt_of_birth		date,
  prev_empl		varchar2(500),
  experience		varchar2(200),
  dt_of_join		date,
  dt_of_ter		date,
  desig			varchar2(50),
  epf_ded_flg		varchar2(03),
  lwf_ded_flg           varchar2(03),
  epf_reg_no		varchar2(50),
  fpf_ded_flg		varchar2(03),
  fpf_reg_no		varchar2(50),
  ppf_ded_flg		varchar2(03),
  ppf_reg_no		varchar2(50),
  esi_ded_flg		varchar2(03),
  esi_reg_no		varchar2(50),
  ptax_ded_flg		varchar2(03),
  ptax_reg_no		varchar2(50),
  itax_ded_flg		varchar2(03),
  itax_pa_no		varchar2(50),
  ac_ix                 number(18,0),
  basic_rate		number(12,2) not null,
  da_rate		number(12,2) not null,
  med_rate		number(12,2) not null,
  hra_rate		number(12,2) not null,
  stwel_rate		number(12,2) not null,
  othrs_rate            number(12,2) not null,
  othrs_part		varchar2(200)
)
/
drop public synonym df_py_emp
/
create public synonym df_py_emp for df_gnb_py_emp
/
grant all on df_py_emp to min_user
/
-- attendance
create table tr_gnb_py_att
( min_uid    number        	default UID,
  min_udt    date          	DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  att_ix     number(18,0) constraint tr_gnb_py_att_PK primary key,
  emp_ix     number(18,0) not null constraint tr_gnb_py_att_F1 
                           references df_gnb_py_emp( emp_ix ),
  prd_ix     number(18,0) not null constraint tr_gnb_py_att_F2 
                           references df_gnb_py_prd( prd_ix ), 
  reg_att    number(5,2) not null,
  reg_pl     number(5,2) not null,
  reg_cl     number(5,2) not null,
  reg_sl     number(5,2) not null,
  reg_ot     number(6,2) not null,
  reg_ml     number(5,2) not null,
  reg_lwop   number(5,2) not null,
  unauth_abs number(5,2) not null,
  oth_adj    number(6,2) not null,
  it_ded     number(6,2) not null
)
/
drop public synonym tr_py_att
/
create public synonym tr_py_att for tr_gnb_py_att
/
grant all on tr_py_att to min_user
/
--
-- employee Pay per period as calculaled / generated 
--
--
create table ti_gnb_py_pay
( min_uid     number  default UID,
  min_udt     date    DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  pc_ix	      number(18,0) constraint ti_gnb_py_pay_PK primary key,
  emp_ix      number(18,0) not null constraint ti_gnb_py_pay_F1 
                            references df_gnb_py_emp( emp_ix ),
  prd_ix      number(18,0) not null constraint ti_gnb_py_pay_F2 
                            references df_gnb_py_prd( prd_ix ),
  att_ix      number(18,0) not null constraint ti_gnb_py_pay_F3 
                            references tr_gnb_py_att( att_ix ),  
  codept_ix   number(18,0) not null constraint df_gnb_py_pay_F4 
                            references df_gnb_py_codept( codept_ix ),
  basic_ba    number(12,2),
  basic_amt   number(12,2),
  basic_rate  number(12,2),
  da_ba	      number(12,2),
  da_rate     number(12,2),
  da_amt      number(12,2),
  med_ba      number(12,2),
  med_rate    number(12,2),
  med_amt     number(12,2),
  hra_ba      number(12,2),
  hra_rate    number(12,2),
  hra_amt     number(12,2),
  othrs_ba    number(12,2),
  othrs_rate  number(12,2),
  othrs_amt   number(12,2),
  stwel_ba    number(12,2),
  stwel_rate  number(12,2),
  stwel_amt   number(12,2),
  ptax_ba     number(12,2),
  ptax_amt    number(12,2),
  itax_ba     number(12,2),
  itax_amt    number(12,2),
  empe_epf_ba number(12,2),
  empe_epf_rate	number(12,2),
  empe_epf_amt	number(12,2),
  empr_epf_ba	number(12,2),
  empr_epf_rate	number(12,2),
  empr_epf_amt	number(12,2),
  empe_fpf_ba	number(12,2),
  empe_fpf_rate	number(12,2),
  empe_fpf_amt	number(12,2),
  empr_fpf_ba	number(12,2),
  empr_fpf_rate	number(12,2),
  empr_fpf_amt	number(12,2),
  empe_ppf_ba 	number(12,2),
  empe_ppf_rate	number(12,2),
  empe_ppf_amt	number(12,2),
  empr_ppf_ba	number(12,2),
  empr_ppf_rate	number(12,2),
  empr_ppf_amt	number(12,2),
  empe_esi_ba	number(12,2),
  empe_esi_rate	number(12,2),
  empe_esi_amt	number(12,2),
  empr_esi_ba	number(12,2),
  empr_esi_rate	number(12,2),
  empr_esi_amt	number(12,2),
  emp_tot_earn	number(12,2),
  emp_tot_ded	number(12,2),
  emp_tot_pay	number(12,2),
  oth_adj	number(12,2),
  adv_ded	number(12,2),
  emp_net_pay	number(12,2),
  mode_of_pay   varchar2(10),
  cheque_no     varchar2(20),
  amount	number(12,2),
  ch_date       date,
  is_bank_br    varchar2(50),
  emp_lwf_amt	number(12,2),
  empr_lwf_amt  number(12,2)
)
/
drop public synonym ti_py_pay
/
create public synonym ti_py_pay for ti_gnb_py_pay
/
grant all on ti_py_pay to min_user
/
--
--  sum of pay components for each period and
--  calculations based on the sum
--
create table ti_gnb_py_paysum
( min_uid	number       default UID,
  min_udt	date         DEFAULT sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  paysum_ix	number(18,0)  constraint ti_gnb_py_paysum_PK primary key,
  prd_ix	number(18,0)  not null constraint ti_gnb_py_paysum_F1 
                                references df_gnb_py_prd( prd_ix ),
  codept_ix	number(18,0)  not null constraint ti_gnb_py_paysum_F3 
                                references df_gnb_py_codept( codept_ix ),
  epf_adm_chrg_ba   number(12,2) not null,
  epf_adm_chrg_rate number(12,2) not null,
  epf_adm_chrg_amt  number(12,2) not null,
  edli_ba           number(12,2) not null,
  edli_rate         number(12,2) not null,
  edli_rate_amt     number(12,2) not null,
  edli_adm_chrg_ba  number(12,2) not null,
  edli_adm_chrg_rate number(12,2) not null,
  edli_adm_chrg_amt number(12,2) not null
)
/
drop public synonym ti_py_paysum
/
create public synonym ti_py_paysum for ti_gnb_py_paysum
/
grant all on ti_py_paysum to min_user
/
--
--  sum of pay components for each period co. wise and
--  calculations based on the sum dept
--
create table ti_gnb_py_paysum_co
( min_uid	number       default UID,
  min_udt	date         DEFAULT sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  paysum_co_ix	number(18,0)  constraint ti_gnb_py_paysum_co_PK primary key,
  prd_ix	number(18,0)  not null constraint ti_gnb_py_paysum_co_F1 
                                references df_gnb_py_prd( prd_ix ),
  co_ix	number(18,0)  not null constraint ti_gnb_py_paysum_co_F3 
                                references df_co( co_ix ),
  epf_adm_chrg_ba   number(12,2) not null,
  epf_adm_chrg_rate number(12,2) not null,
  epf_adm_chrg_amt  number(12,2) not null,
  edli_ba           number(12,2) not null,
  edli_rate         number(12,2) not null,
  edli_rate_amt     number(12,2) not null,
  edli_adm_chrg_ba  number(12,2) not null,
  edli_adm_chrg_rate number(12,2) not null,
  edli_adm_chrg_amt number(12,2) not null
)
/
drop public synonym ti_py_paysum_co
/
create public synonym ti_py_paysum_co for ti_gnb_py_paysum_co
/
grant all on ti_py_paysum_co to min_user
/
create table tr_gnb_py_adv
( min_uid       number        default UID,
  min_udt       date          DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  adv_ix	number(18,0)  constraint tr_gnb_py_adv_PK primary key,
  emp_ix	number(18,0)  not null constraint tr_gnb_py_adv_F1 
                		references df_gnb_py_emp( emp_ix ),
  codept_ix   number(18,0)    not null constraint df_gnb_py_adv_F2 
                                references df_gnb_py_codept( codept_ix ),
  adv_dt	date,
  adv_amt	number(12,2),
  adv_inst_amt	number(12,2),
  narration     varchar2(2000),
  notes         varchar2(500),
  co_ix         number(18,0),
  site_ix       number(18,0),
  pb_ix         number(18,0),
  fa_ix         number(18,0),
  emp_ac_ix     number(18,0),
  cr_ac_ix      number(18,0)
)
/
drop public synonym tr_py_adv
/
create public synonym tr_py_adv for tr_gnb_py_adv
/
grant all on tr_py_adv to min_user
/
create table ti_gnb_py_advadj
( min_uid    	number 	default UID,
  min_udt    	date   	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  advadj_ix	number(18,0)	constraint ti_gnb_py_advadj_PK primary key,
  emp_ix	number(18,0)	not null constraint ti_gnb_py_advadj_F1 
                      	          references df_gnb_py_emp( emp_ix ),
  adv_ix	number(18,0)	not null constraint ti_gnb_py_advadj_F2 
                 		  references tr_gnb_py_adv( adv_ix ),
  pc_ix         number(18,0) not null constraint ti_gnb_advadj_F3 
                            references ti_gnb_py_pay( pc_ix ), 
  prd_ix        number(18,0) not null constraint ti_gnb_advadj_F4 
                            references df_gnb_py_prd( prd_ix ),
  codept_ix     number(18,0) not null constraint df_gnb_py_pay_F5
                            references df_gnb_py_codept( codept_ix ),
  advadj_dt	date,
  advadj_amt	number(12,2),
  co_ix         number(18,0),
  site_ix       number(18,0),
  pb_ix         number(18,0),
  fa_ix         number(18,0),
  emp_ac_ix     number(18,0),
  dr_ac_ix      number(18,0)
)
/
drop public synonym ti_py_advadj
/
create public synonym ti_py_advadj for ti_gnb_py_advadj
/
grant all on ti_py_advadj to min_user
/
--
-- leave
--
--
create table df_gnb_py_leave
( min_uid    number	      default UID,
  min_udt    date	      DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  leave_ix   	number(18,0) constraint df_gnb_py_leave_PK primary key,
  emp_ix		number(18,0)  not null constraint df_gnb_py_leave_F1 
                		            references df_gnb_py_emp( emp_ix ),  
  codept_ix       number(18,0)  not null constraint df_gnb_py_leave_F2 
                                	references df_gnb_py_codept( codept_ix ),
  from_dt    date,
  pl_bal     number(5,2) not null,
  cl_bal     number(5,2) not null,
  sl_bal     number(5,2) not null,
  ml_bal     number(5,2) not null,
  valid_upto date,
  unique (emp_ix, from_dt)
)
/
drop public synonym df_py_leave
/
create public synonym df_py_leave for df_gnb_py_leave
/
grant all on df_py_leave to min_user
/

--

