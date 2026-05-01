ALTER TABLE "MIN"."DF_GNB_RJOB"
       ADD ("VEHICLE_IN" DATE);

ALTER TABLE "MIN"."TR_GNB_RJOB_REQ"
       ADD ("REQ_SLNO" NUMBER(5,0));

ALTER TABLE "MIN"."TR_GNB_RJOB_WORK"
       ADD ("HELDUP_FOR" VARCHAR2(50));

ALTER TABLE "MIN"."DF_GNB_MODELGRP"
       ADD ("BODYBUILD_PRD" NUMBER(5,0));


ALTER TABLE MIN."DF_GNB_MODEL"
       ADD ("BODYBUILD_PRD" NUMBER(5,0));

ALTER TABLE MIN."DF_GNB_KEY_CUST"
       ADD ("SPOUSE_BRTH_DT" DATE,
	"ADDRESS" VARCHAR2(300),
       "AREA_IX" NUMBER(18,0),
       "APPLICATION" VARCHAR2(250),
       "MARK_SEG" VARCHAR2(250));

ALTER TABLE MIN."DF_GNB_KEY_CUST" ADD ( CONSTRAINT KEY_CUST_AREA_CD_F1 FOREIGN KEY  (
       "AREA_IX"
       ) REFERENCES min."DF_GNB_AREA"
        );

drop view min.vdf_gnb_chas
;
create view min.vdf_gnb_chas as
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
grant select on min.vdf_gnb_chas to min_user
;
