drop view min.vtr_tc
;
create view min.vtr_tc
as
select 	1	as rec_iss		,
			co_ix					as co_ix,				
			bank_ref_dt   		as ref_dt,
			bank_ref_no   		as ref_no,	
			tcno_ix       		as tcno_ix,		
			currency_ix   		as currency_ix,			
			tc_preffix    		as tc_preffix,
			tc_fr_no      		as tc_fr_no,
			tc_to_no      		as tc_to_no,
			tc_denomination   as tc_denomination,
			tc_qnty       		as qnty,
			bank_ac_ix			as ac_ix,						
			'df_tcno'			as source
	from	min.df_tcno
	union all
	select 	5	as rec_iss	,
				s.co_ix			,
				s.docdt			,
				s.docno			,				
				sd.tcno_ix		,
				sd.currency_ix	,
				sd.tc_preffix    		,
				sd.tc_fr_no      		,
				sd.tc_to_no      		,
				sd.tc_denomination   ,
				- isnull(sd.tc_qnty,0),
				if s.agent_ix is null then (s.cust_ix) endif,					 	
				'tr_sale_detl'
	from	min.tr_sale_detl	sd,
			min.tr_sale			s
	where	sd.sale_ix = s.sale_ix and sd.tcno_ix is not null
;

grant all on min.vtr_tc to min_user;
