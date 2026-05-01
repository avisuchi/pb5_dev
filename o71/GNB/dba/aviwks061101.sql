create table min.df_gnb_key_cust
( min_uid    	number(18,0) 	default UID,
  min_udt    	date          	DEFAULT sysdate,
  min_mid    	varchar2(50),
  min_stat   	varchar2(50),
  key_cust_ix   	number(18,0)  	constraint df_gnb_key_cust_PK primary key,
  key_cust_cd varchar2(50),
  key_cust_title varchar2(250),
  dt_of_brth date,
  dt_of_anv date);

grant all on min.df_gnb_key_cust to min_user ;


alter table min.df_gnb_chas  add (key_cust_ix number(18,0) 
										constraint df_gnb_chas_F3 
										references min.df_gnb_key_cust( key_cust_ix ));

alter table min.df_gnb_vcust  add (key_cust_ix number(18,0) 
										constraint df_gnb_vcust_F3 
										references min.df_gnb_key_cust( key_cust_ix ));

alter table min.df_gnb_chas add(dely_dt date);


drop view vdf_gnb_chas
;
create view vdf_gnb_chas as
select
	cs.chas_ix, 
	cs.chas_no, 
	cs.model_ix, 
	cs.eng_no,
  	decode(sd.vhbl_ix,null,cs.cust_title,cu.vcust_title) as cust_title,
  	decode(sd.vhbl_ix,null,cs.address,cu.address) as address,
	cs.reg_no,
	cs.reg_dt,
	pd.vhbl_ix,
	sd.vhbl_ix as sale_vhbl_ix,
	decode(pd.vhbl_ix,null,cs.inv_no,pd.vhbl_no) as inv_no,
	decode(pd.vhbl_ix,null,cs.inv_dt,pd.vhbl_dt) as inv_dt,
	cs.dealer,
	cs.dealer_cd,
	decode(pd.vhbl_ix,null,cs.vhbl_co_ix,ph.co_ix) as vhbl_co_ix,
	cs.cust_type,
	cs.dely_dt,
	cs.key_cust_ix	
	from 	min.df_gnb_chas cs,
			min.vtr_gnb_v_purc_detl pd,
			min.vtr_gnb_v_sale_detl sd,
			min.df_gnb_vcust cu,
			min.tr_gnb_v_vhbl ph
	where cs.chas_ix = pd.chas_ix(+)
	  and cs.chas_ix = sd.chas_ix(+)
	  and sd.vcust_ix = cu.vcust_ix(+)
	  and pd.vhbl_ix = ph.vhbl_ix(+)
;
grant select on vdf_gnb_chas to min_user
;

alter table min.tr_gnb_w_wsbl add(bill_dtm date);