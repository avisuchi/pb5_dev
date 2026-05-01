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
