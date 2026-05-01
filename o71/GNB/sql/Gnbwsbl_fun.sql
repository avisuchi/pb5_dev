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