
create index aradj_ix_drnt on min.tr_drnt(aradj_ix);

create index aradj_ix_crnt on min.tr_crnt(aradj_ix);

alter table min.tr_drnt add(size1 numeric(8,2) , size2 numeric(8,2));
alter table min.tr_crnt add(size1 numeric(8,2) , size2 numeric(8,2));

drop table min.tr_reel_opbl;

create table min.tr_reel_opbl
	(
		min_uid 		varchar(50) NOT NULL DEFAULT current user,
		min_mid 		varchar(50)  ,
		min_stat 	varchar(50)  ,
		opbl_ix		numeric(18,0)	,
		co_ix			numeric(18,0)	,
		acyear_ix	numeric(18,0)	,
		godown_ix	numeric(18,0)	,
		qlty_ix		numeric(18,0)	,
		doc_dt		date	NOT NULL	,		
		doc_no		varchar(50)		,
		tot_wt		numeric(12,2)	,
		no_of_bales	numeric(12,2)	,
		no_of_reams	numeric(12,2)	,				
		rate			numeric(12,2)	,
		amt			numeric(12,2)	,
		size1			numeric(8,2)	,
		size2			numeric(8,2)	,
		narration   varchar(500)	,
		primary key (opbl_ix),
		foreign key ( co_ix ) references min.df_co( co_ix ),
		foreign key ( acyear_ix ) references min.df_acyear( acyear_ix ),
		foreign key ( godown_ix ) references min.df_godown( godown_ix ),
		foreign key ( qlty_ix ) references min.df_qlty( qlty_ix )
	);

grant all on min.tr_reel_opbl to min_user;


drop view min.vti_reel_itld
;
create view min.vti_reel_itld 
as
select 	if(isnull(op.tot_wt,0) >=0) then
				0 else 4 endif			as rec_iss,
			op.co_ix						as co_ix,
			op.godown_ix				as godown_ix,
			op.qlty_ix					as qlty_ix,
			op.doc_dt					as itld_dt,
			op.doc_dt					as xitld_dt,
			op.doc_no						as ref_no,
		 	isnull(op.tot_wt,0)			as qnty,
			isnull(op.no_of_bales,0)	as bales,
			isnull(op.no_of_reams,0)	as reams,
			op.opbl_ix						as doc_hdr_ix,
			0									as doc_detl_ix,
			'tr_reel_opbl'					as source,
			0									as cust_ix,
			op.rate						as rate,
			isnull(op.size1,0)		as size1,
			isnull(op.size2,0)		as size2,
			ql.qlty_cd					as qlty_cd,
			ql.qlty_title				as qlty_title,
			ql.gsm						as gsm
			
	from	min.tr_reel_opbl	op,
			min.df_qlty			ql
	where	op.qlty_ix = ql.qlty_ix 
	and	ql.ream_real = 'R'

union all 

select 	1								as rec_iss,
			ph.co_ix						as co_ix,
			ph.godown_ix				as godown_ix,
			pd.qlty_ix					as qlty_ix,
			ph.recvd_date				as itld_dt,
			ph.recvd_date				as xitld_dt,
			ph.docno						as ref_no,
		 	isnull(pd.qnty,0)			as qnty,
			isnull(pd.no_of_bale,0)	as bales,
			isnull(pd.no_of_ream,0)	as reams,
			pd.purch_ix					as doc_hdr_ix,
			pd.purch_detl_ix			as doc_detl_ix,
			'tr_purch_detl'			as source,
			ph.suppl_ix					as cust_ix,
			pd.rate						as rate,
			isnull(pd.size1,0)		as size1,
			isnull(pd.size2,0)		as size2,
			ql.qlty_cd					as qlty_cd,
			ql.qlty_title				as qlty_title,
			ql.gsm						as gsm
			
	from	min.tr_purch_detl	pd,
			min.tr_purch		ph,
			min.df_qlty			ql
	where	pd.purch_ix = ph.purch_ix
	and	pd.qlty_ix = ql.qlty_ix 
	and	ql.ream_real = 'R'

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
			cn.amt/cn.tot_wt			as rate,
			isnull(cn.size1,0)		as size1,
			isnull(cn.size2,0)		as size2,
			ql.qlty_cd					as qlty_cd,
			ql.qlty_title				as qlty_title,
			ql.gsm						as gsm					
	from	min.tr_crnt	cn,min.df_qlty ql
  where	cn.qlty_ix = ql.qlty_ix 
	 and	ql.ream_real = 'R'

union all

select 	5								as rec_iss,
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
			isnull(id.size1,0),
			isnull(id.size2,0),
			ql.qlty_cd,
			ql.qlty_title,
			ql.gsm						
	from	min.tr_chal_inv_detl	   id,
			min.tr_chal_inv 			ih,
			min.df_qlty					ql
	where	id.inv_ix = ih.inv_ix
	and	id.qlty_ix = ql.qlty_ix
	and	ql.ream_real = 'R'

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
			dn.amt/tot_wt				as rate,
			isnull(dn.size1,0)		as size1,
			isnull(dn.size2,0)		as size2,
			ql.qlty_cd					as qlty_cd,
			ql.qlty_title				as qlty_title,
			ql.gsm						as gsm					
	from	min.tr_drnt	dn,min.df_qlty ql
  where	dn.qlty_ix = ql.qlty_ix 
	 and	ql.ream_real = 'R';

grant all on min.vti_reel_itld to min_user;

alter table min.tr_chal_inv add(free_dely varchar(10),										  
										  free_dely_qnty numeric(12,2));
alter table min.tr_chal_inv add mill_dely_qnty numeric(12,2);

alter table min.tr_order_detl add (dely_from_mill varchar(10),
											  for_cust varchar(50),
											  notes varchar(200) ) ;
	

