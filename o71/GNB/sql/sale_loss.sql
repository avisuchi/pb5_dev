drop table tr_gnb_sale_loss_detl
/
drop table min.tr_gnb_sale_loss
/
create table min.tr_gnb_sale_loss
( min_uid	number	default uid,
  min_udt	date	default sysdate,
  min_mid	varchar2(50),
  min_stat	varchar2(50),
  loss_ix	number(18,0) constraint tr_gnb_sale_loss_PK primary key,
  co_ix		number(18,0) not null constraint tr_gnb_sale_loss_F1 
				references min.df_co( co_ix ),
  godown_ix number(18,0)  not null constraint  tr_gnb_sale_loss_F3
				references min.df_godown( godown_ix ),  
  doc_no  	varchar2(50),
  doc_dt	   date not null,
  cust_ix 	number(18,0) not null constraint tr_gnb_sale_loss_F2
				references df_gnb_cust( cust_ix ),
  dept		varchar2(50) not null ,
  tot_value number(12,2),  
  notes		varchar2(250),
  narration varchar2(500)
  
)  	
/
grant all on tr_gnb_sale_loss to min_user
/
create table tr_gnb_sale_loss_detl
( loss_ix		number(18,0) constraint tr_gnb_sale_loss_detl_F1
				references tr_gnb_sale_loss( loss_ix ),
  loss_detl_ix	number(18,0) constraint tr_gnb_sale_loss_detl_PK primary key,
  slno		number(18,0), 
  item_ix		number(18,0) not null constraint tr_gnb_sale_loss_detl_F2
				references df_item( item_ix ),
  qnty		number(18,4),
  stk_qnty  number(18,4),
  sp_rate	number(12,2),
  item_value number(12,2),
  notes		varchar2(200)
)
/
grant all on tr_gnb_sale_loss_detl to min_user
/