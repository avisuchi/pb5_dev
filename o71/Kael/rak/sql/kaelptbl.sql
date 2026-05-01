drop table df_pt_item
/
drop table log_df_pt_item
/
Create table df_pt_item                 /* Power Tiller Item Master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  pt_item_ix      number(18,0)  constraint df_pt_it_PK primary key 
                                constraint df_pt_it_F1 
                                references df_item(item_ix)
)
/
grant all on df_pt_item to min_user
/
create table log_df_pt_item
( min_muid   number default UID,
  min_mudt   date   default SYSDATE,
  min_mseq   number(18,0),
  min_uid      number,   
  min_udt      date,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  pt_item_ix      number(18,0)
)
/
create or replace trigger df_pt_item_aud
after update or delete
on df_pt_item
for each row
begin
  insert into log_df_pt_item
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      pt_item_ix)
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.pt_item_ix);
end;
/
---
create view dfv_pt_item as
 select item_ix, item_cd, item_title, item_uom, item_type, notes
  from df_item, df_pt_item where df_item.item_ix = df_pt_item.pt_item_ix
/
grant all on dfv_pt_item to min_user
/
---
drop table df_pt_rt
/
drop table log_df_pt_rt
/
create table df_pt_rt
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  rt_ix      number(18,0)  constraint df_pt_rt_PK primary key,
  rt_cd      char(15)  constraint df_pt_rt_cd unique,
  rt_type    varchar(15)   constraint rt_type_upper_case 
                             check( rt_type = upper( rt_type ) ),
  pt_item_ix    number(18,0)  not null constraint df_pt_rt_F1
                             references df_pt_item( pt_item_ix ),
  from_dt    date,
  rt_desc    varchar2(1000),
  rt_price   varchar2(500),
  dlr_comm_amt number(12,2),
  addl_comm_amt  number(12,2),
  pb_ix      number(18,0),
  notes      varchar2(500),
  stax_ix    number(18,0) constraint df_pt_rt_F2
                             references df_pt_stax( stax_ix )
)
--- create unique index here ??
/
grant all on df_pt_rt to min_user
/
create table log_df_pt_rt
( min_muid   number       default UID,
  min_mudt   date         default SYSDATE,
  min_mseq   number(18,0),
  min_uid    number,
  min_udt    date,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  rt_ix      number(18,0),
  rt_cd      char(15),
  rt_type    varchar(15),
  pt_item_ix    number(18,0),
  from_dt    date,
  rt_desc    varchar2(1000),
  rt_price   varchar2(500),
  dlr_comm_amt number(12,2),
  addl_comm_amt  number(12,2),
  pb_ix      number(18,0),
  notes      varchar2(500)
)
/
create or replace trigger df_pt_rt_aud
after update or delete
on df_pt_rt
for each row
begin
  insert into log_df_pt_rt
    ( min_mseq, min_uid, min_udt, min_mid, min_stat,
      rt_ix, rt_cd, rt_type, pt_item_ix, from_dt, rt_desc, 
      rt_price, dlr_comm_amt, addl_comm_amt, pb_ix, notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.rt_ix, :old.rt_cd, :old.rt_type, 
      :old.pt_item_ix, :old.from_dt, :old.rt_desc, :old.rt_price, 
      :old.dlr_comm_amt, :old.addl_comm_amt, :old.pb_ix, :old.notes );
end;
/
-----
drop table df_pt_rt_detl
/
drop table log_df_pt_rt_detl
/
create table df_pt_rt_detl
(  rt_ix        number(18,0) not null constraint df_pt_rt_detl_F1
                              references df_pt_rt( rt_ix ),
   rt_detl_ix   number(18,0) not null,
   detl_desc    varchar2(50),
   amt          number(12,2),
   fa_ix        number(18,0)    constraint df_pt_rt_detl_F2
                                references df_ac(ac_ix),
   drcr         varchar2(2),
   print_summ   varchar2(50),
     constraint df_pt_rt_detl_PK primary key( rt_ix, rt_detl_ix )
)
/
grant all on df_pt_rt_detl to min_user
/
create table log_df_pt_rt_detl
(  min_mseq   number(18,0),
   rt_ix        number(18,0),
   rt_detl_ix   number(18,0),
   detl_desc    varchar2(50),
   amt          number(12,2),
   fa_ix        number(18,0),
   drcr         varchar2(2),
   print_summ   varchar2(50)
)
/
create or replace trigger df_pt_rt_detl_aud
after update or delete
on df_pt_rt_detl
for each row
begin
  insert into log_df_pt_rt_detl
  ( min_mseq, rt_ix, rt_detl_ix, detl_desc,
    amt, fa_ix, drcr, print_summ)
  values
  ( seq_site.nextval,
    :old.rt_ix, :old.rt_detl_ix, :old.detl_desc,
    :old.amt, :old.fa_ix, :old.drcr, :old.print_summ );
end;
/
----
drop table tr_pt_ord
/
drop table log_tr_pt_ord
/
create table tr_pt_ord
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  ptord_ix    number(18,0)  constraint tr_pt_ord_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_ord_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_ord_F2 
                              references df_site( site_ix ),
  pt_item_ix  number(18,0)  not null constraint tr_pt_ord_F3
                             references df_pt_item( pt_item_ix ),
  rt_ix       number(18,0)   not null constraint tr_pt_ord_F4 
                              references df_pt_rt( rt_ix),
  cust_ix     number(18,0)  not null constraint tr_pt_ord_F5
			      references df_pt_cust( cust_ix ), 
  cust_addr   varchar2(200),
  cust_ordno  varchar2(15),
  cust_orddt  date          not null,
  dealer_ix   number(18,0)  constraint tr_pt_ord_F7 
                              references df_pt_cust(cust_ix),
  dlr_comm_amt number(12,2),
  addl_comm_part varchar2(50),
  addl_comm_amt  number(12,2),
  qnty        number(18,0),
  rt_desc     varchar2(1000),
  rt_price    varchar2(500),
  deliv_days  number(4,0),
  pay_terms   varchar2(50),
  amt_refund  varchar2(50),
  cash_fa_ix  number(18,0)    constraint tr_pt_ord_F8
                               references tr_fa(fa_ix),
  cash_ac_ix  number(18,0)    constraint tr_pt_ord_F9
                               references df_ac(ac_ix),
  cash_adj_ix number(18,0),
  cash_amt    number(12,2),
  cash_narration varchar2(500),
  notes       varchar2(500)
)
/
grant all on tr_pt_ord to min_user
/
create table log_tr_pt_ord
( min_muid     number       default UID,
  min_mudt     date         default SYSDATE,
  min_mseq     number(18,0),
  min_uid      number,        
  min_udt      date,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  ptord_ix    number(18,0),
  co_ix       number(18,0),
  site_ix     number(18,0),
  pt_item_ix  number(18,0),
  rt_ix       number(18,0),
  cust_ix     number(18,0), 
  cust_addr   varchar2(200),
  cust_ordno  varchar2(15),
  cust_orddt  date,
  dealer_ix   number(18,0),
  dlr_comm_amt number(12,2),
  addl_comm_part varchar2(50),
  addl_comm_amt  number(12,2),
  qnty        number(18,0),
  rt_desc     varchar2(1000),
  rt_price    varchar2(500),
  deliv_days  number(4,0),
  pay_terms   varchar2(50),
  amt_refund  varchar2(50),
  cash_fa_ix  number(18,0),
  cash_ac_ix  number(18,0),
  cash_adj_ix number(18,0),
  cash_amt    number(12,2),
  cash_narration varchar2(500),
  notes       varchar2(500)
)
/
create or replace trigger tr_pt_ord_aud
after update or delete
on tr_pt_ord
for each row
begin
  insert into log_tr_pt_ord
  ( min_mseq, min_uid, min_udt, min_mid, min_stat, ptord_ix, co_ix,
    site_ix, pt_item_ix, rt_ix, cust_ix, cust_addr, cust_ordno,
    cust_orddt, dealer_ix, dlr_comm_amt, addl_comm_part, addl_comm_amt,
    qnty, rt_desc, rt_price, deliv_days, pay_terms, amt_refund,
    cash_fa_ix, cash_ac_ix, cash_adj_ix, cash_amt, cash_narration,
    notes )
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat, 
      :old.ptord_ix, :old.co_ix,
    :old.site_ix, :old.pt_item_ix, :old.rt_ix, :old.cust_ix, :old.cust_addr, 
    :old.cust_ordno, :old.cust_orddt, :old.dealer_ix, :old.dlr_comm_amt, 
    :old.addl_comm_part, :old.addl_comm_amt, :old.qnty, :old.rt_desc, :old.rt_price, 
    :old.deliv_days, :old.pay_terms, :old.amt_refund, :old.cash_fa_ix, 
    :old.cash_ac_ix, :old.cash_adj_ix, :old.cash_amt, 
    :old.cash_narration, :old.notes );
end;
/
---
drop table tr_pt_bl
/
drop table log_tr_pt_bl
/
create table tr_pt_bl
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  ptbl_ix     number(18,0)  constraint tr_pt_bl_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_bl_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_bl_F2 
                              references df_site( site_ix ),
  pt_item_ix  number(18,0)  not null constraint tr_pt_bl_F3
                             references df_pt_item( pt_item_ix ),
  rt_ix       number(18,0)   not null constraint tr_pt_bl_F4 
                              references df_pt_rt( rt_ix),
  cust_ix     number(18,0)  not null constraint tr_pt_bl_F5
			      references df_pt_cust( cust_ix ), 
  cust_addr   varchar2(200),
  ord_ix      number(18,0)  constraint tr_pt_bl_F8
			      references tr_pt_ord( ptord_ix ),
  cust_ordno  varchar2(15),
  cust_orddt  date,
  dealer_ix   number(18,0)  constraint tr_pt_bl_F7 
                              references df_pt_cust(cust_ix),
  dlr_comm_amt number(12,2),
  addl_comm_part varchar2(50),
  addl_comm_amt  number(12,2),
  challan_dt  date,
  challan_no  varchar2(50),
  invoice_dt  date          not null,
  invoice_no  varchar2(50),
  qnty        number(18,0),
  rt_desc     varchar2(1000),
  rt_price    varchar2(500),
  itld_ix     number(18,0),
  fa_ix       number(18,0)      constraint tr_pt_bl_F6
                                references tr_fa( fa_ix ),
  cash_fa_ix  number(18,0)      constraint tr_pt_bl_F9
                                references tr_fa( fa_ix ),
  cash_ac_ix  number(18,0)      constraint tr_pt_bl_F10
                                references df_ac(ac_ix),
  adj_ix      number(18,0),
  cash_amt    number(12,2),
  cash_narration varchar2(500),
  notes       varchar2(500),
  cust_ac_ix  number(18,0)      constraint tr_pt_bl_F11
                                references df_ac( ac_ix ),
  cust_inv_amt  number(14,2),
  cust_rt       number(14,2)
)
/
grant all on tr_pt_bl to min_user
/
create table log_tr_pt_bl
( min_muid     number       default UID,
  min_mudt     date         default SYSDATE,
  min_mseq     number(18,0),
  min_uid      number,        
  min_udt      date,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  ptbl_ix      number(18,0),
  co_ix        number(18,0),
  site_ix      number(18,0),
  pt_item_ix   number(18,0),
  rt_ix        number(18,0),
  cust_ix      number(18,0), 
  cust_addr    varchar2(200),
  ord_ix       number(18,0),
  cust_ordno   varchar2(15),
  cust_orddt   date,
  dealer_ix   number(18,0),
  dlr_comm_amt number(12,2),
  addl_comm_part varchar2(50),
  addl_comm_amt  number(12,2),
  challan_dt   date,
  challan_no   varchar2(50),
  invoice_dt   date,
  invoice_no   varchar2(50),
  qnty         number(18,0),
  rt_desc      varchar2(1000),
  rt_price     varchar2(500),
  itld_ix      number(18,0),
  fa_ix        number(18,0),
  cash_fa_ix  number(18,0),
  cash_ac_ix  number(18,0),
  adj_ix      number(18,0),
  cash_amt    number(12,2),
  cash_narration varchar2(500),
  notes        varchar2(500),
  cust_ac_ix  number(18,0),
  cust_inv_amt  number(14,2),
  cust_rt     number(14,2)
)
/
create or replace trigger tr_pt_bl_aud
after update or delete
on tr_pt_bl
for each row
begin
  insert into log_tr_pt_bl
  ( min_mseq, min_uid, min_udt, min_mid, min_stat,
    ptbl_ix , co_ix, site_ix, pt_item_ix, rt_ix,
    cust_ix, cust_addr, ord_ix, cust_ordno, cust_orddt, dealer_ix,
    dlr_comm_amt, addl_comm_part, addl_comm_amt, challan_dt, 
    challan_no, invoice_dt, invoice_no, qnty, rt_desc, rt_price, itld_ix,
    fa_ix, cash_fa_ix, cash_ac_ix, adj_ix, cash_amt,  cash_narration,
    notes, cust_ac_ix, cust_inv_amt, cust_rt
)
  values
    ( seq_site.nextval, :old.min_uid, :old.min_udt, :old.min_mid, :old.min_stat,
      :old.ptbl_ix, :old.co_ix, :old.site_ix, :old.pt_item_ix, :old.rt_ix,
    :old.cust_ix, :old.cust_addr, :old.ord_ix, :old.cust_ordno,
    :old.cust_orddt, :old.dealer_ix, :old.dlr_comm_amt, :old.addl_comm_part,
    :old.addl_comm_amt, :old.challan_dt, :old.challan_no, :old.invoice_dt,
    :old.invoice_no, :old.qnty, :old.rt_desc, :old.rt_price, :old.itld_ix,
    :old.fa_ix, :old.cash_fa_ix, :old.cash_ac_ix, :old.adj_ix,
    :old.cash_amt, :old.cash_narration, :old.notes,
    :old.cust_ac_ix, :old.cust_inv_amt, :old.cust_rt );
end;
/
-------
--Power Tiller Delivery
---
drop table tr_pt_do
/
create table tr_pt_do
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  do_ix     number(18,0)  constraint tr_pt_do_PK primary key,
  do_no     varchar2(15),
  delivery_dt   date,
  chesis_no     varchar2(15),
  engine_no     varchar2(15),
  qnty          number(18,0),
  ptbl_ix       number(18,0) not null constraint tr_pt_do_f1
										references tr_pt_bl(ptbl_ix),
  pt_item_ix  number(18,0)  not null constraint tr_pt_do_F2
                             references df_pt_item( pt_item_ix ),
  del_taken_by  varchar2(50),
  delear_code   varchar2(15),
  dt_of_do      date   
)
/
grant all on tr_pt_do to min_user
/
--  Supplier Master  for powertiller supply
--
drop table df_pt_pt_supp
/
create table df_pt_pt_supp
( min_uid    number        default UID,
  min_udt    date          DEFAULT sysdate,
  min_mid    varchar2(50),
  min_stat   varchar2(50),  
  supp_ix    number(18,0)  constraint df_pt_pt_supp_PK primary key,
  supp_cd    char(15)      constraint supp_cd_pt_upper_case 
                               check( supp_cd = upper( supp_cd ) ),
  supp_title varchar2(50)  not null,
  address    varchar2(200),  
  category   varchar2(10)
)
/
grant all on df_pt_pt_supp to min_user
/
---Master table for power tiller Purchase

drop table tr_pt_lc
/
create table tr_pt_lc
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  co_ix          number(18,0)  constraint tr_pt_lc_F1
                                 references df_co( co_ix ),
  site_ix        number(18,0)  constraint tr_pt_lc_F2
                                 references df_site( site_ix ),
  lc_ix      number(18,0)  constraint tr_pt_lc_PK primary key,
  lc_no	 varchar2(15),
  lc_dt	 date ,         
  supp_ix        number(18,0)  constraint tr_pt_lc_F3
                                 references df_pt_pt_supp( supp_ix ),
  agent_ix        number(18,0)  constraint tr_pt_lc_F4
                                 references df_pt_pt_supp( supp_ix ), 
  lc_appx_amt    number(14,2),  
  intimation_dt  date,
  retirement_dt  date,
  pb_ix          number(18,0)  constraint tr_pt_lc_F5
                                 references df_pb( pb_ix ),
  bank_ac_ix                   constraint tr_pt_lc_F6
                                references df_ac( ac_ix ),
  purc_ac_ix     number(18,0)  constraint tr_pt_lc_F7
                                references df_ac( ac_ix ),
  fa_ix          number(18,0)  ,  
  purch_amt      number(14,2), 
  narration      varchar2(200)
)
/
grant all on tr_pt_lc to min_user
/
--- detail 
drop table tr_pt_lc_detl
/
create table tr_pt_lc_detl
( lc_ix      number(18,0)  not null constraint tr_pt_lc_detl_F1
                                 references tr_pt_lc( lc_ix ),
  lc_detl_ix number(18,0)  constraint tr_pt_lc_detl_pk primary key,  
  item_ix        number(18,0)  constraint tr_pt_lc_detl_F2
                                 references df_item( item_ix ),  
  qnty        number(14,2),  
  slno           number(5,0)     
)
/
grant all on  tr_pt_lc_detl to min_user
/
---Expences For Power Tiller Consignment
drop table tr_pt_lc_exp
/
create table tr_pt_lc_exp
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  co_ix          number(18,0)  constraint tr_pt_lc_exp_F1
                                 references df_co( co_ix ),
  site_ix        number(18,0)  constraint tr_pt_lc_exp_F2
                                 references df_site( site_ix ),
  exp_ix      number(18,0)  constraint tr_pt_lc_exp_PK primary key,
  ref_no	  varchar2(15),
  recd_dt     date,
  lc_ix      number(18,0)      constraint tr_pt_lc_exp_F3
					references tr_pt_lc(lc_ix),
  pb_ix          number(18,0)  constraint tr_pt_lc_exp_F5
                                 references df_pb( pb_ix ),
  bank_ac_ix                   constraint tr_pt_lc_exp_F6
                                references df_ac( ac_ix ),
  purc_ac_ix     number(18,0)  constraint tr_pt_lc_exp_F7
                                references df_ac( ac_ix ),
  fa_ix          number(18,0)  ,  
  exp_amt      number(14,2), 
  narration      varchar2(200)
)
/
grant all on tr_pt_lc_exp to min_user
/

---Entry of power tiller production
---For free item per P/T
drop table tr_pt_prod
/
create table tr_pt_prod
( min_uid       number        default UID,
  min_udt       date          DEFAULT sysdate,
  min_mid       varchar2(50),
  min_stat      varchar2(50),
  tiller_ix     number(18,0)  constraint tr_pt_prod_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_prod_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_prod_F2 
                              references df_site( site_ix ),  
  chesis_no     varchar2(15),
  engine_no     varchar2(15),
  pt_item_ix    number(18,0)  not null constraint tr_pt_prod_F3
                             references df_pt_item( pt_item_ix ),
  prod_dt	    date,	
  do_no         varchar2(15),
  delivery_dt   date,  
  qnty          number(18,0),
  ptbl_ix       number(18,0)  constraint tr_pt_prod_F4
										references tr_pt_bl(ptbl_ix),
  del_taken_by  varchar2(50),
  delear_ix     number(18,0)constraint tr_pt_prod_F5
								references df_pt_cust(cust_ix),
  dt_of_do      date , 
  narration     varchar2(200)
)
/
grant all on tr_pt_prod to min_user
/
drop table df_pt_free_item
/
create table df_pt_free_item
( 
  pt_item_ix    number(18,0)  not null constraint df_pt_free_item_f1
                             references df_pt_item( pt_item_ix ),
  qnty          number(18,0),
  item_ix       number(18,0)  not null constraint df_pt_free_item_f2
					references df_item(item_ix),  
  narration     varchar2(200) ,
  unique (pt_item_ix,item_ix)
)
/
drop table tr_pt_finish_issue
/
create table tr_pt_finish_issue
( min_uid       number        default UID,
  min_udt       date          DEFAULT sysdate,
  min_mid       varchar2(50),
  min_stat      varchar2(50),
  fissue_ix   number(18,0)  constraint tr_pt_finish_issue_PK primary key,
  co_ix 	  number(18,0) not null constraint  tr_pt_finish_issue_f1
					references df_co(co_ix),
  site_ix	  number(18,0)  constraint  tr_pt_finish_issue_f4
					references df_site(site_ix),
  tiller_ix   number(18,0)  not null constraint tr_pt_finish_issue_f2
					references tr_pt_prod(tiller_ix),
  ref_no      varchar2(15),
  pt_item_ix  number(18,0)  not null constraint tr_pt_finish_issue_f3
					references df_item(item_ix),
  issue_dt        date,
  qnty        number(8,2),
  narration   varchar2(250)	
)
/
grant all on tr_pt_finish_issue to min_user
/

drop table tr_pt_sale_ret
/
create table tr_pt_sale_ret
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  sale_ret_ix     number(18,0)  constraint tr_pt_sale_ret_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_sale_ret_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_sale_ret_F2 
                              references df_site( site_ix ),
  ptbl_ix	  number(18,0)   constraint tr_pt_sale_ret_F12 
                              references tr_pt_bl( ptbl_ix ),
  pt_item_ix  number(18,0)  constraint tr_pt_sale_ret_F3
                             references df_pt_item( pt_item_ix ),
  rt_ix       number(18,0)   constraint tr_pt_sale_ret_F4 
                              references df_pt_rt( rt_ix),
  cust_ix     number(18,0)  constraint tr_pt_sale_ret_F5
			      	references df_pt_cust( cust_ix ),  
  dealer_ix   number(18,0)  constraint tr_pt_sale_ret_F7 
                              references df_pt_cust(cust_ix),
  ret_rcvd_ix number(18,0)  constraint tr_pt_sale_ret_F13 
                              references tr_pt_sale_ret_rcvd(ret_rcvd_ix),
  dlr_comm_amt number(12,2),
  addl_comm_part varchar2(50),
  addl_comm_amt  number(12,2),  
  ret_dt  date          not null,
  ref_no  varchar2(50),
  qnty        number(18,0),
  rt_desc     varchar2(1000),
  rt_price    varchar2(500),
  itld_ix     number(18,0),
  fa_ix       number(18,0)      constraint tr_pt_sale_ret_F6
                                references tr_fa( fa_ix ),
  pb_ix      number(18,0),
  cash_fa_ix  number(18,0)      constraint tr_pt_sale_ret_F9
                                references tr_fa( fa_ix ),
  cash_ac_ix  number(18,0)      constraint tr_pt_sale_ret_F10
                                references df_ac(ac_ix),
  adj_ix      number(18,0),
  cash_amt    number(12,2),
  cash_narration varchar2(500),
  notes       varchar2(500),
  cust_ac_ix  number(18,0)      constraint tr_pt_sale_ret_F11
                                references df_ac( ac_ix ),
  cust_inv_amt  number(14,2),
  cust_rt       number(14,2)
)
/
grant all on tr_pt_sale_ret to min_user
/
drop table tr_pt_sale_ret_detl
/
create table tr_pt_sale_ret_detl
( 
  sale_ret_detl_ix     number(18,0)  constraint tr_pt_sale_ret_detl_PK 
						primary key,
  sale_ret_ix number(18,0)  constraint tr_pt_sale_ret_detl_f1
				references tr_pt_sale_ret(sale_ret_ix),  
  detl_desc    varchar2(50),
  amt          number(12,2),
  fa_ix        number(18,0)    constraint tr_pt_sale_ret_detl_F2
                                references df_ac(ac_ix),
  drcr         varchar2(2),
  print_summ   varchar2(50)  
)
/
grant all on tr_pt_sale_ret_detl to min_user
/


drop table tr_pt_sale_ret_rcvd
/
create table tr_pt_sale_ret_rcvd
( min_uid       number        default UID,
  min_udt       date          DEFAULT sysdate,
  min_mid       varchar2(50),
  min_stat      varchar2(50),
  ret_rcvd_ix   number(18,0)  constraint tr_pt_sale_ret_rcvd_PK primary key,
  co_ix 	  number(18,0) not null constraint  tr_pt_sale_ret_rcvd_f1
					references df_co(co_ix),
  site_ix	  number(18,0)  constraint  tr_pt_sale_ret_rcvd_f4
					references df_site(site_ix),
  tiller_ix   number(18,0)  constraint tr_pt_sale_ret_rcvd_f2
					references tr_pt_prod(tiller_ix),
  ref_no      varchar2(15),
  pt_item_ix  number(18,0)  not null constraint tr_pt_sale_ret_rcvd_f3
					references df_item(item_ix),
  rcvd_dt        date,
  qnty        number(8,2),
  narration   varchar2(250),
  new_tiller_ix number(18,0)  constraint tr_pt_sale_ret_rcvd_f5
					references tr_pt_prod(tiller_ix)	
)
/
grant all on tr_pt_sale_ret_rcvd to min_user
/
alter table tr_pt_prod add(return varchar(10))
/

--Table stru for PT Purchase Return
drop table tr_pt_lc_ret
/
create table tr_pt_lc_ret
( min_uid        number        default UID,
  min_udt        date          default sysdate,
  min_mid        varchar2(50),
  min_stat       varchar2(50),
  co_ix          number(18,0)  not null constraint tr_pt_lc_ret_F1
                                 references df_co( co_ix ),
  site_ix        number(18,0)  constraint tr_pt_lc_ret_F2
                                 references df_site( site_ix ),
  lc_ix      number(18,0)  constraint tr_pt_lc_ret_F3 
					   references tr_pt_lc(lc_ix),
  ret_lc_ix      number(18,0)  constraint tr_pt_lc_ret_PK primary key,
  ref_no	 varchar2(15),
  doc_dt	 date ,         
  supp_ix        number(18,0)  constraint tr_pt_lc_ret_F4
                                 references df_pt_pt_supp( supp_ix ),   
  narration      varchar2(200)
)
/
grant all on tr_pt_lc_ret to min_user
/
--- detail 
drop table tr_pt_lc_ret_detl
/
create table tr_pt_lc_ret_detl
( ret_lc_ix      number(18,0)  not null constraint tr_pt_lc_ret_detl_F1
                                 references tr_pt_lc_ret( ret_lc_ix ),
  ret_lc_detl_ix number(18,0)  constraint tr_pt_lc_ret_detl_pk primary key,  
  item_ix        number(18,0)  constraint tr_pt_lc_ret_detl_F2
                                 references df_item( item_ix ),  
  qnty        number(14,2),  
  slno           number(5,0)     
)
/
grant all on tr_pt_lc_ret_detl to min_user
/
--Debit note & Credit note

drop table tr_pt_debit
/
create table tr_pt_debit
( min_uid     number        default UID,
  min_udt     date          DEFAULT sysdate,
  min_mid     varchar2(50),
  min_stat    varchar2(50),
  debit_ix     number(18,0)  constraint tr_pt_debit_PK primary key,
  co_ix       number(18,0)  not null constraint tr_pt_debit_F1 
                              references df_co( co_ix ),
  site_ix     number(18,0)  not null constraint tr_pt_debit_F2 
                              references df_site( site_ix ),
  ptbl_ix	  number(18,0)   constraint tr_pt_debit_F3 
                              references tr_pt_bl( ptbl_ix ),  
  fa_ix       number(18,0)   constraint tr_pt_debit_F4
                                references tr_fa( fa_ix ),
  pb_ix  	  number(18,0) ,
  ref_no	  varchar(15),
  doc_dt	  date,
  amt		  number(10,2),
  cust_ix     number(18,0)  not null constraint tr_pt_debit_F5
			      	references df_pt_cust( cust_ix ),
  cust_ac_ix  number(18,0)      constraint tr_pt_debit_F6
                                references df_ac( ac_ix ),
  adj_ix      number(18,0),
  narration      varchar2(500)
)
/
grant all on tr_pt_debit  to min_user
/
drop table tr_pt_debit_detl
/
create table tr_pt_debit_detl
( debit_detl_ix     number(18,0)  constraint tr_pt_debit_detl_PK 
						primary key,
  debit_ix number(18,0)  constraint tr_pt_debit_detl_f1
				references tr_pt_debit(debit_ix),  
  detl_desc    varchar2(50),
  amt          number(12,2),
  fa_ix        number(18,0)    constraint tr_pt_debit_detl_F2
                                references df_ac(ac_ix),
  drcr         varchar2(2),
  print_summ   varchar2(50)  
)
/
grant all on tr_pt_debit_detl to min_user
/

CREATE TABLE MIN."TR_PT_LC_FA_DETL"
       ("LC_FA_DETL_IX" NUMBER(18,0) NOT NULL CONSTRAINT 						TR_PT_LC_FA_DETL_P1 PRIMARY KEY,
       "LC_IX" NUMBER(18,0) CONSTRAINT TR_PT_LC_FA_DETL_F1
					REFERENCES TR_PT_LC(LC_IX),
       "DETL_DESC" VARCHAR2(50),
       "AMT" NUMBER(12,2),
       "AC_IX" NUMBER(18,0) CONSTRAINT TR_PT_LC_FA_DETL_F2
					REFERENCES DF_AC(AC_IX),
       "DRCR" VARCHAR2(2),
       "PRINT_SUMM" VARCHAR2(50));
GRANT ALL ON TR_PT_LC_FA_DETL TO MIN_USER;





Create table df_pt_salesman                 /* Power Tiller salesman Master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  salesman_title varchar2(100) not null,
salesman_ix      number(18,0)  constraint df_pt_salesman_PK primary key ,
emp_ix number(18,0)            constraint df_pt_salesman_F1 
                                references df_kael_py_emp(emp_ix)
)
/
grant all on df_pt_salesman to min_user
/
***************************************************************************

Create table df_pt_trg                 /* P/T salesman target master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  target       number(10) not null,
  area         varchar2(50), 
  target_ix    number(18,0)     constraint df_pt_trg_PK primary key ,
  salesman_ix  number(18,0)     constraint df_pt_trg_F1 
                                references df_pt_salesman(salesman_ix)
)
/
grant all on df_pt_trg to min_user
/
****************************************************************************

Create table df_pt_prev_actsale   /* P/T salesman previous actual sale master */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  qnty         number(10) not null,
  area         varchar2(50), 
  year         date,   
  prev_actsale_ix  number(18,0) constraint df_pt_prev_actsale_PK primary key ,
  salesman_ix  number(18,0)     constraint df_pt_prev_actsale_F1 
                                references df_pt_salesman(salesman_ix)
)
/
grant all on df_pt_prev_actsale to min_user
/

alter table tr_pt_bl add(salesman_ix number(18,0)constraint df_pt_bl_F9 
                                references df_pt_salesman(salesman_ix))


*************************************************************************
Create table df_pt_prev_ptsale   /* P/T  previous actual sale  */
( min_uid      number        default UID,   
  min_udt      date          default SYSDATE,
  min_mid      varchar2(50),
  min_stat     varchar2(50),
  qnty         number(10) ,
  warr_val     number(10,2), 
  sp_sls_val number(10,2),
  till_dt         date,   
  prev_ptsale_ix  number(18,0) constraint df_pt_prev_ptsale_PK primary key ,
  dealer_ix       number(18,0) constraint df_pt_prev_ptsale_F1 
                               references df_pt_cust(cust_ix)
)
/
grant all on df_pt_prev_ptsale to min_user
/
**************************************************************************

CREATE VIEW VTR_SPBL_CP_OF_WARR_LIST(CUST_IX, SPBL_DT, ITEM_IX,TOT_VAL) AS
 SELECT "MIN"."TR_PT_SPBL"."CUST_IX",   
         "MIN"."TR_PT_SPBL"."SPBL_DATE",   
         "MIN"."TR_PT_SPBL_DETL"."ITEM_IX",   
           MIN."TR_PT_SPBL_DETL"."QNTY" * nvl( MIN."DF_PT_SP_RT"."SP_RATE",0) 
    FROM "MIN"."DF_PT_CUST",   
         "MIN"."DF_PT_SP_RT",   
         "MIN"."TR_PT_SPBL",   
         "MIN"."TR_PT_SPBL_DETL"  
   WHERE ( "MIN"."DF_PT_CUST"."CUST_IX" = "MIN"."TR_PT_SPBL"."CUST_IX" ) and  
         ( "MIN"."DF_PT_SP_RT"."ITEM_IX" = "MIN"."TR_PT_SPBL_DETL"."ITEM_IX" ) and  
         ( "MIN"."TR_PT_SPBL"."SPBL_IX" = "MIN"."TR_PT_SPBL_DETL"."SPBL_IX" ) and  
         (  MIN."DF_PT_CUST"."CUST_TYPE" = 'D' ) AND  
         ( MIN."DF_PT_SP_RT"."SP_RT_TYPE" = 'C' ) AND  
         ( MIN."TR_PT_SPBL"."SP_RT_TYPE" = 'W' ) AND  
         ( MIN."DF_PT_SP_RT"."FROM_DT" <= MIN."TR_PT_SPBL"."SPBL_DATE" ) ;    
 
*********************************************************************************
alter table min.tr_pt_bl add(salesman_ix number(18,0));

