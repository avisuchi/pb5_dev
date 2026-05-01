alter table min.tr_fa add (
	log_id 		number(12,0));

alter table min.min_const add(min_const_ix number(18,0));

create index tr_fa_i1 on min.tr_fa(fa_date)
;

create index tr_fa_detl_i3 on min.tr_fa_detl( adj_id )
;

create index ti_itld_itld_dt_i on min.ti_itld( itld_dt )
;
create index ti_itld_item_ix_i on min.ti_itld( item_ix )
;
create index tr_pt_spmrin_doc_dt_i on min.tr_pt_spmrin( doc_dt )
; 
create index tr_pt_spbl_spbl_dt_i on min.tr_pt_spbl( spbl_date )
;
create index tr_pt_spmrin_min_mid_i on min.tr_pt_spmrin( min_mid )
;
create index tr_pt_spmrin_supp_ix_i on min.tr_pt_spmrin( supp_ix )
;
create index tr_pt_spbl_min_mid_i on min.tr_pt_spbl(min_mid )
;
create index tr_pt_spbl_cust_ix_i on min.tr_pt_spbl( cust_ix )
;
create index ti_itld_item_gdw_ix_i on min.ti_itld( item_ix,godown_ix )
;
create index tr_fa_min_mid_i on min.tr_fa(min_mid )
;

create index tr_spmrin_detl_item_ix_i on min.tr_pt_spmrin_detl( item_ix )
;
create index tr_spbl_detl_item_ix_i on min.tr_pt_spbl_detl( item_ix )
;

create index tr_sp_ordind_cust_ix_i on min.tr_pt_sp_ordind( cust_ix )
;
create index tr_sp_ordind_ord_dt_i on min.tr_pt_sp_ordind( sp_ordind_dt )
;
create index tr_sp_ordind_ref_no_i on min.tr_pt_sp_ordind( ref_no )
;
create index tr_sp_ordind_detl_item_ix_i on min.tr_pt_sp_ordind_detl( item_ix )
;

create index tr_spind_spind_dt_i on min.tr_pt_spind( spind_dt )
;
create index tr_pt_spind_detl_item_ix_i on min.tr_pt_spind_detl( item_ix )
;

create index tr_sppurc_supp_ix_i on min.tr_pt_sppurc( supp_ix )
;
create index tr_sppurc_doc_dt_i on min.tr_pt_sppurc( doc_dt )
;
create index tr_pt_sppurc_detl_item_ix_i on min.tr_pt_sppurc_detl( item_ix )
;

alter table min.tr_pt_spmrin_detl 
			add(rate_in_dolar number(12,2),
			    dolar_rt	  number(12,2),
			    lc_exp	  number(12,2));

alter table min.tr_pt_spmrin 
			add(tot_lc_exp	  number(12,2));



alter table min.tr_pt_spmrin_detl disable all triggers;

update min.tr_pt_spmrin_detl d 
	set 	d.rate = min.f_sp_rt(d.item_ix,sysdate,'C') 
	where 	d.rate = 0 or d.rate is null;

commit;
update min.tr_pt_spmrin_detl d 
	set 	d.matl_val = d.rate * d.qnty_accepted,
		d.supp_tot_amt = d.rate * d.qnty_accepted
	where 	d.matl_val = 0 or d.matl_val is null;
commit;

alter table min.tr_pt_spmrin_detl enable all triggers;


alter table min.ti_itld disable all triggers;

update min.ti_itld
	 set min.ti_itld.rate = 
		(select min.tr_pt_spmrin_detl.rate from min.tr_pt_spmrin_detl	     
		  where min.ti_itld.itld_ix = min.tr_pt_spmrin_detl.itld_ix )
	where (min.ti_itld.rate = 0 or min.ti_itld.rate is null) and
	      (min.ti_itld.min_mid = 'd_tr_pt_spmrin_detl_1');
commit;

update min.ti_itld
	 set min.ti_itld.value = 
		(select min.tr_pt_spmrin_detl.matl_val from min.tr_pt_spmrin_detl	     
		  where min.ti_itld.itld_ix = min.tr_pt_spmrin_detl.itld_ix )
	where (min.ti_itld.value = 0 or min.ti_itld.value is null) and
	      (min.ti_itld.min_mid = 'd_tr_pt_spmrin_detl_1');
commit;

alter table min.ti_itld enable all triggers;

commit;