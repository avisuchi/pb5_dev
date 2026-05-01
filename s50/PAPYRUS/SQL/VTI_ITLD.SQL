drop view min.vti_itld
;
create view min.vti_itld 
as
select 			1			as rec_iss,
			ph.co_ix		as co_ix,
			ph.godown_ix		as godown_ix,
			pd.qlty_ix		as qlty_ix,
			ph.recvd_date		as itld_dt,
			ph.recvd_date		as xitld_dt,
			ph.docno		as ref_no,
		 	isnull(pd.qnty,0)	as qnty,
			isnull(pd.no_of_bale,0)as bales,
			isnull(pd.no_of_ream,0)as reams,
			pd.purch_ix		as doc_hdr_ix,
			pd.purch_detl_ix	as doc_detl_ix,
			'tr_purch_detl'		as source,
			ph.suppl_ix		as cust_ix,
			pd.rate			as rate,
			ph.pb_ix			as pb_ix
	from	min.tr_purch_detl	pd,
		min.tr_purch		ph
	where	pd.purch_ix = ph.purch_ix


union all

select 	2	as rec_iss,
			cn.co_ix,
			cn.godown_ix,
			cn.qlty_ix,
			cn.crnt_dt,
			cn.crnt_dt,
			cn.crnt_no,
		 	isnull(cn.tot_wt,0),			
			isnull(cn.no_of_bales,0),
			isnull(cn.no_of_reams,0),
			cn.crnt_ix,
			0,
			'tr_crnt',
			cn.cust_ix,
			cn.amt / (if cn.tot_wt = 0 then 1 else cn.tot_wt endif),
			cn.pb_ix as pb_ix					
	from	min.tr_crnt	cn	
	where   cn.qlty_ix is not null

union all

select 			5	as rec_iss,
			ih.co_ix,
			ih.godown_ix,
			id.qlty_ix,
			ih.chal_dt,
			ih.dely_dt,
			ih.chal_no,
		 	- isnull(id.qnty,0),
			- isnull(id.no_of_bales,0),
			- isnull(id.no_of_reams,0),
			id.inv_ix,
			id.inv_detl_ix,
			'tr_inv_detl',
			ih.cust_ix,
			id.rate_1,
			ih.pb_ix as pb_ix
	from	min.tr_chal_inv_detl	   id,
			min.tr_chal_inv ih
	where	id.inv_ix = ih.inv_ix

union all

select 	6	as rec_iss,
			dn.co_ix,
			dn.godown_ix,
			dn.qlty_ix,
			dn.drnt_dt,
			dn.drnt_dt,
			dn.drnt_no,
		 	- isnull(dn.tot_wt,0),
			- isnull(dn.no_of_bales,0),
			- isnull(dn.no_of_reams,0),
			dn.drnt_ix,
			0,
			'tr_drnt',
			dn.cust_ix,
			dn.amt / (if dn.tot_wt = 0 then 1 else dn.tot_wt endif),
			dn.pb_ix
	from	min.tr_drnt	dn 
	where dn.qlty_ix is not null
union all
select 7 as rec_iss,
    ph.co_ix as co_ix,
    ph.from_godown_ix as godown_ix,
    pd.item_ix as qlty_ix,
    ph.docdt as itld_dt,
    ph.docdt as xitld_dt,
    ph.docno as ref_no,
    -isnull(pd.qnty,0) as qnty,
   - isnull(no_of_bales,0),
	- isnull(no_of_reams,0),
    pd.issue_ix as doc_hdr_ix,
    pd.issue_detl_ix as doc_detl_ix,
	'd_tr_issue_1' as source,
    null as cust_ix,
    pd.rate as rate,
    null as pb_ix 
	 from
    min.tr_issue_detl as pd,
    min.tr_issue as ph 
	 where  pd.issue_ix = ph.issue_ix
union all
select 3 as rec_iss,
    ph.co_ix as co_ix,
    ph.godown_ix as godown_ix,
    pd.item_ix as qlty_ix,
    ph.docdt as itld_dt,
    ph.docdt as xitld_dt,
    ph.docno as ref_no,
    isnull(pd.qnty,0) as qnty,
    isnull(no_of_bales,0),
	 isnull(no_of_reams,0),
    pd.issue_ix as doc_hdr_ix,
    pd.issue_detl_ix as doc_detl_ix,
	'd_tr_rcpt_1' as source,
    null as cust_ix,
    pd.rate as rate,
    null as pb_ix 
	 from
    min.tr_issue_detl as pd,
    min.tr_issue as ph 
	 where  pd.issue_ix = ph.issue_ix
;




grant all on min.vti_itld  to min_user;
