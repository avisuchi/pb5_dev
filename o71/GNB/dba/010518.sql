-- send / setup df_fa_post for itl dealer
-- menu : w_veh_purc_reg_itl,
--	  w_veh_sals_reg_itl
--   w_rjob_in_progress_rpt
-- min_const : spbl_ftg_1, 2


alter table min.df_gnb_labr add
(
	our_hrs				number(7,2),	
	mf_hrs				number(7,2)
)
;

alter table df_gnb_rjob add
( 	rjob_dtm 	date,
	mech_ix		number(18,0) ,
	is_active	char(1)
)
;

alter table df_gnb_rjob add
	constraint tr_gnb_rjob_F11 
	foreign key (mech_ix) 
	references df_gnb_mech( mech_ix )
;

create index df_gnb_rjob_i11 on min.df_gnb_rjob( is_active, rjob_ix )
;


alter table tr_gnb_spch add
(
	iss_dtm			date
)
;

alter table tr_gnb_spchbl_detl add
(
	rjob_req_ix		number(18,0),
	canc_qnty		number(18,4)	
)
;
alter table tr_gnb_spchbl_detl add
	constraint tr_gnb_spchbl_detl_f11
	foreign key ( rjob_req_ix ) 
	references tr_gnb_rjob_req( rjob_req_ix )
;

alter table min.tr_gnb_v_vhbl add
(
	excs_amt				number(12,2),
	cess_amt				number(12,2),
	stax_ix				number(18,0) constraint tr_gnb_v_vhbl_F9
               references df_gnb_stax( stax_ix ) ,
	stax_rt				number(6,2),
	stax_amt				number(12,2),
	surc_rt				number(6,2),
	surc_amt				number(12,2),
	insu_amt				number(12,2),
	othr_exp_desc		varchar2(500),
	dlr_type				char(1)
)
;



alter table min.df_item add
(
	alt_item_cd		varchar(50)
)
;

create or replace 
function f_get_rjob_req_amt(p_rjob_ix in number, p_ason_date in date)
	return number
is
	n_iss_amt	number(12,2);
	n_retn_amt	number(12,2);
	n_req_amt	number(12,2);
begin

	n_iss_amt := 0;
	n_retn_amt := 0;
	n_req_amt := 0;

	select  	sum( round( nvl(cd.ch_qnty,0) * nvl(cd.net_rt,0), 2) )
		into 	n_iss_amt
  	from 	"MIN"."TR_GNB_SPCHBL_DETL" cd,
	  		"MIN"."TR_GNB_SPCH" ch
	where ch.rjob_ix = p_rjob_ix
	  and cd.spch_ix = ch.spch_ix
	  and ch.spch_date <= nvl( p_ason_date, ch.spch_date )
	  and ch.chal_prf <> 'P';

	select 	sum( round( nvl(dd.qnty,0) * nvl(dd.net_rt,0), 2) )
		into  n_retn_amt		
	from 	"MIN"."TR_GNB_DCN1_IDETL" dd, 
			"MIN"."TR_GNB_DCN1" dh,
	  		"MIN"."TR_GNB_SPCH" ch
	where dh.spch_ix = ch.spch_ix
	  and dh.doc_dt is null
-- ie, no FA posting
	  and dh.rcv_dt <= nvl( p_ason_date, dh.rcv_dt )
	  and dd.dcn1_ix = dh.dcn1_ix
	  and ch.rjob_ix = p_rjob_ix;

	n_req_amt := nvl( n_iss_amt, 0 ) - nvl( n_retn_amt, 0 );
	
	return nvl(n_req_amt,0);
	
exception
when others then
	n_req_amt := nvl( n_iss_amt, 0 ) - nvl( n_retn_amt, 0 );
	return n_req_amt;
end;
/
grant execute on f_get_rjob_req_amt to public
/
	



