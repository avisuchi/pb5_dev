 select		max(ch.bill_sub_no) as sub_no,
				max(ch.bill_sub_dt) as sub_dt,
				max(ch.bill_fa_dt) as fa_dt,
				(ch.bill_no) as bill_no,
				max(ch.bill_dt) as bill_dt,
				(ch.cons_note_no) as cn_no,
				max(ch.cons_note_dt) as cn_dt,
				max(ch.contract_amt) as payable,
				max(ag.agent_title)	as agt_nm,
				max(ag.agent_ix)	as agt_ix,
         	sum(pd.agt_amt) as d_agt_amt,
				sum(pd.tds_amt) as d_tds_amt,
				sum(pd.surch_tds_amt) as d_surch_amt,
				max(ch.co_ix) as co_ix,
				'A' as rpt_type
    FROM "min"."tr_pmnt_adv" ph,   
         "min"."tr_pmnt_adv_detl" pd,   
         "min"."tr_cons" ch ,
			"min"."df_agent" ag
   WHERE 	( pd."pmnt_adv_ix" = ph."pmnt_adv_ix" )
      and  	( ch."cons_ix" = pd."cons_ix" )
		and	( ch."agent_ix" = ag."agent_ix" ) 
		and	(ag.agent_type = 'M',0.1) 
		and	ph.docdt >= date( '2000-11-13')				
		and	ph.docdt <= date( '2000-11-13')				
		and	( d_tds_amt <> 0 or d_surch_amt <> 0 )
	group by ch."bill_no" ,
				ch."cons_note_no"
;