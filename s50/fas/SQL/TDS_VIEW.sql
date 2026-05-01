create view min.vdf_tds_vouch as
(select 'V' as pay_type,
			fd.amt as amount,
			fa.fa_date as fa_date,
			tds_fa.tds_amt*-1 as tds,
			fa.ref_no as ref_no,
			fd.narration as narration,
			fa.co_ix as co_ix,
			fa.fa_ix as fa_ix,
			fd.ac_ix as ac_ix 
from 	min.tr_fa as fa,
		min.tr_fa_detl as fd,
		min.df_ac as ac,
(select 	tr_fa_detl.fa_ix as fa_ix,
			sum(tr_fa_detl.amt) as tds_amt,
			max(tr_fa_detl.narration) as narr 
from 		min.tr_fa_detl,
			min.df_fa_post as fp 
where 	tr_fa_detl.drcr = 'C' 
and 		tr_fa_detl.ac_ix = fp.ac_ix 
and 		fp.module_id = 'd_tr_tds_certi' 
group by tr_fa_detl.fa_ix) as tds_fa (fa_ix,tds_amt,narr) 
where 	fd.ac_ix = ac.ac_ix 
and 		fa.fa_ix = fd.fa_ix 
and 		fa.fa_ix = tds_fa.fa_ix 
and 		fa.min_mid = 'd_tr_fas_fa_1' 
and 		fd.drcr = 'D'

========================================================================

create view
  min.vdf_pymnt_prov as 
(select 'A' as pay_type,
       	tr_cons.cons_note_no as cons_no,
			tr_cons.cons_note_dt as billdt,
			'' as billno,
			tr_pmnt_adv.docno as doc_no,
			tr_pmnt_adv.docdt as doc_dt,
			tr_pmnt_adv_detl.agt_amt as amount,
			tr_pmnt_adv_detl.tds_amt as tds,
			tr_pmnt_adv_detl.surch_tds_amt as surch_tds,
			df_agent.agent_ix as agt_ix,
			tr_pmnt_adv.pb_ix as pbix,
			tr_pmnt_adv.agt_ac_ix as agt_acix,
			tr_pmnt_adv_detl.pmnt_adv_detl_ix as pymnt_provi_ix,
			tr_cons.co_ix as co_ix,
			'' as narration 
from 	min.tr_pmnt_adv,
		min.tr_pmnt_adv_detl,
		min.tr_cons,
		min.df_agent 
where	(tr_pmnt_adv_detl.pmnt_adv_ix = tr_pmnt_adv.pmnt_adv_ix) 
and	(tr_cons.cons_ix = tr_pmnt_adv_detl.cons_ix) 
and	(tr_cons.agent_ix = df_agent.agent_ix) 
and	((tr_pmnt_adv_detl.tds_amt <> 0) 
or		(tr_pmnt_adv_detl.surch_tds_amt <> 0)) 

union all 

select 'P' as pay_type,
	tr_cons.cons_note_no as cons_no,
	tr_cons.bill_dt as billdt,
	tr_cons.bill_no as billno,
	tr_cons.frght_bill_no as doc_no,
	tr_cons.frght_bill_dt as doc_dt,
	(tr_cons.contract_amt-isnull
((select sum(agt_amt) 
from 	min.tr_pmnt_adv_detl,
		min.tr_pmnt_adv 
where tr_cons.cons_ix = tr_pmnt_adv_detl.cons_ix 
and 	tr_pmnt_adv.pmnt_adv_ix = tr_pmnt_adv_detl.pmnt_adv_ix 
and 	tr_pmnt_adv.adv_final_pmnt = 'A'),0)) 
as 	amount,tr_cons.frght_tds_amt 
as 	tds,tr_cons.frght_surch_amt 
as 	surch_tds,df_agent.agent_ix 
as 	agt_ix,tr_cons.frght_pb_ix 
as 	pbix,tr_cons.agt_ac_ix 
as 	agt_acix,tr_cons.cons_ix 
as 	pymnt_provi_ix,tr_cons.co_ix 
as 	co_ix,'' as narration 
from 	min.tr_cons,min.df_agent 
where	(frght_bill_no is not null) 
and	(tr_cons.agent_ix = df_agent.agent_ix) 
and	((tr_cons.frght_tds_amt <> 0) 
or		(tr_cons.frght_surch_amt <> 0))                                                                                              