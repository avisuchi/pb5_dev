


drop view	min.vti_py_outst	;


create view 	min.vti_py_outst
(	
	co_ix, codept_ix, emp_ix, ref_no, ref_dt, amt, ty	
)	
as		
select 	cdp.co_ix, cdp.codept_ix, pay.emp_ix, 'Salary', prd.prd_to_dt, pay.emp_net_pay, 'S' 	
from		min.df_py_codept	cdp,
			min.df_py_prd		prd,
			min.ti_py_pay		pay						
where		pay.codept_ix = cdp.codept_ix		
and		pay.prd_ix = prd.prd_ix	

union all	

select	cdp.co_ix, cdp.codept_ix, rcv.emp_ix, rcv.docno, rcv.docdt, rcv.amount, 'R'		
from		min.df_py_codept	cdp,
			min.tr_py_recv		rcv			
where		rcv.codept_ix = cdp.codept_ix		

union all	

select	cdp.co_ix, cdp.codept_ix, pmt.emp_ix, pmt.docno, pmt.docdt, (pmt.amount * -1), 'P'		
from		min.df_py_codept	cdp,
			min.tr_py_pmnt		pmt			
where		pmt.codept_ix = cdp.codept_ix		

;


grant all on min.vti_py_outst to min_user	;	
