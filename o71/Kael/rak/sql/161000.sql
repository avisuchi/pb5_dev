ALTER TABLE MIN."TR_PT_SPMRIN"
       ADD ("SP_RT_TYPE" VARCHAR2(20));

ALTER TABLE MIN."TR_PT_LC_EXP"
       ADD ("CQ_NO" VARCHAR2(20),
       "CH_CLG_DT" DATE);

alter table min.tr_pt_sp_ordind add(
	sp_disc_rt		numeric(6,2),
   sp_disc_amt		numeric(12,2),  
   stax_ix       	numeric(18,0),
   stax_rt			numeric(6,2),
   stax_amt			numeric(12,2),
   surc_rt			numeric(6,2),
   surc_amt			numeric(12,2),
   ro_amt			numeric(3,2),
   net_amt  		numeric(12,2),   
   sp_rt_type    	varchar2(20));

alter table min.tr_pt_sp_ordind_detl add(amt numeric(12,2));