//view for reel stock

drop view min.vti_itld_rls
;
create view min.vti_itld_rls 
as
select 	1	as rec_iss,
			ch.co_ix,
			ch.godown_ix,
			cd.qlty_ix,
			ch.inchal_rcptdt			as itld_dt,
			ch.inchal_memodt			as xitld_dt,
			ch.inchal_memono			as ref_no,
		 	isnull(rd.net_wt,0)		as qnty,
			1								as bales,			
			cd.inchal_ix				as doc_hdr_ix,
			cd.inchal_detl_ix			as doc_detl_ix,
			'tr_inchal_item_st'		as source
	from	min.tr_inchal_item_st	cd,
			min.tr_inchal_st			ch,
			min.tr_inchal_reel_detl rd
	where	cd.inchal_ix = ch.inchal_ix and
			cd.inchal_detl_ix = rd.inchal_detl_ix
union all
	select 	5	as rec_iss,
			th.co_ix,
			th.godown_ix,
			td.qlty_ix,
			th.doc_dt,
			th.doc_dt,
			th.doc_no,
		 	- isnull(td.qnty,0),
			- 1,			
			td.trns_ix,
			td.trns_detl_ix,
			'tr_trns_sale'
	from	min.tr_trns_sale_detl	td,
			min.tr_trns_sale			th
	where	td.trns_ix = th.trns_ix
union all
select 	6	as rec_iss,
			cah.co_ix,
			cah.godown_ix,
			cad.qlty_ix,
			cah.cutadv_dt,
			cah.cutadv_dt,
			cah.cutadv_no,
		 	- isnull(cad.qnty,0),
			- isnull(cad.no_of_reels,0),			
			cad.cutadv_ix,
			cad.cutadv_detl_ix,
			'tr_cutadv'
	from	min.tr_cutadv_detl	cad,
			min.tr_cutadv			cah
	where	cad.cutadv_ix = cah.cutadv_ix

grant all on  min.vti_itld_rls to min_user;

//View for stock production

drop view min.vti_itld_prd
;
create view min.vti_itld_prd
as
select 	1	as rec_iss,
			bh.co_ix,
			bh.godown_ix,
			bd.qlty_ix,
			bh.bdl_dt			as itld_dt,
			bh.bdl_dt			as xitld_dt,
			bh.ref_no			as ref_no,
		 	isnull(bd.qnty,0)	as qnty,
			isnull(bd.no_of_bales,0)as bales,
			isnull(bd.no_of_reams,0)as reams,
			bd.bdl_ix				as doc_hdr_ix,
			bd.bdl_detl_ix			as doc_detl_ix,
			'tr_daily_bdl'		as source
	from	min.tr_daily_bdl_detl	bd,
			min.tr_daily_bdl			bh
	where	bd.bdl_ix = bh.bdl_ix
union all
select 	2	as rec_iss,
			irh.co_ix,
			irh.godown_ix,
			ird.qlty_ix,
			irh.doc_dt			as itld_dt,
			irh.doc_dt			as xitld_dt,
			irh.doc_no			as ref_no,
		 	isnull(ird.qnty,0)	as qnty,
			isnull(ird.no_of_bales,0)as bales,
			isnull(ird.no_of_reams,0)as reams,
			ird.inv_ret_ix				as doc_hdr_ix,
			ird.inv_ret_detl_ix			as doc_detl_ix,
			'tr_inv_ret'		as source
	from	min.tr_inv_ret_detl	ird,
			min.tr_inv_ret			irh
	where	ird.inv_ret_ix = irh.inv_ret_ix
union all
select 	5	as rec_iss,
			ih.co_ix,
			ih.godown_ix,
			id.qlty_ix,
			ih.inv_dt,
			ih.inv_dt,
			ih.inv_no,
		 	- isnull(id.qnty,0),
			- isnull(id..no_of_bales,0),
			- isnull(id.no_of_reams,0),
			id.inv_ix,
			id.inv_detl_ix,
			'tr_inv_item'
	from	min.tr_inv_detl	id,
			min.tr_inv			ih
	where	id.inv_ix = ih.inv_ix

grant all on  min.vti_itld_prd to min_user;





