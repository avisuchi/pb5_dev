select	('min.df_ac') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.df_ac		tn	
group by	tn.co_ix		

union all	

select	('min.df_pb') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_pb		tn	

union all	

select	('min.df_py_codept') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.df_py_codept		tn	
group by	tn.co_ix		

union all	

select	('min.df_py_emp') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_py_emp		tn	

union all	

select	('min.df_py_leave') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_py_leave		tn	

union all	

select	('min.df_py_prd') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_py_prd		tn	

union all	

select	('min.ti_itld') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.ti_itld		tn	
group by	tn.co_ix		

union all	

select	('min.ti_py_advadj') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.ti_py_advadj		tn	
group by	tn.co_ix		

union all	

select	('min.ti_py_pay') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.ti_py_pay		tn	

union all	

select	('min.ti_py_paysum') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.ti_py_paysum		tn	
group by	tn.co_ix		

union all	

select	('min.ti_py_paysum_co') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.ti_py_paysum_co		tn	
group by	tn.co_ix		

union all	

select	('min.tr_agrmnt') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_agrmnt		tn	
group by	tn.co_ix		

union all	

select	('min.tr_agrmnt_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_agrmnt_detl		tn	

union all	

select	('min.tr_bill') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_bill		tn	
group by	tn.co_ix		

union all	

select	('min.tr_cons') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_cons		tn	
group by	tn.co_ix		

union all	

select	('min.tr_cons_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_cons_detl		tn	

union all	

select	('min.tr_driver') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_driver		tn	

union all	

select	('min.tr_fa') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_fa		tn	
group by	tn.co_ix		

union all	

select	('min.tr_fa_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_fa_detl		tn	

union all	

select	('min.tr_fa_doc') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_fa_doc		tn	

union all	

select	('min.tr_fa_item') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_fa_item		tn	

union all	

select	('min.tr_insurance') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_insurance		tn	

union all	

select	('min.tr_issue') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_issue		tn	
group by	tn.co_ix		

union all	

select	('min.tr_issue_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_issue_detl		tn	

union all	

select	('min.tr_pmnt_adv') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_pmnt_adv		tn	
group by	tn.co_ix		

union all	

select	('min.tr_pmnt_adv_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_pmnt_adv_detl		tn	

union all	

select	('min.tr_prev_repair') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_prev_repair		tn	

union all	

select	('min.tr_purch') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_purch		tn	
group by	tn.co_ix		

union all	

select	('min.tr_purch_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_purch_detl		tn	

union all	

select	('min.tr_purch') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_purch		tn	
group by	tn.co_ix		

union all	

select	('min.tr_py_adv') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_py_adv		tn	
group by	tn.co_ix		

union all	

select	('min.tr_py_att') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_py_att		tn	

union all	

select	('min.tr_py_pmnt') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_py_pmnt		tn	

union all	

select	('min.tr_py_recv') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_py_recv		tn	

union all	

select	('min.tr_pymnt') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_pymnt		tn	
group by	tn.co_ix		

union all	

select	('min.tr_pymnt_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_pymnt_detl		tn	

union all	

select	('min.tr_rcpt') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_rcpt		tn	
group by	tn.co_ix		

union all	

select	('min.tr_rcpt_detl') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_rcpt_detl		tn	

union all	

select	('min.tr_tds_certi') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.tr_tds_certi		tn	
group by	tn.co_ix		

union all	

select	('min.tr_tyre_dismount') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.tr_tyre_dismount		tn	

union all	

select	('min.df_ac_categ') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_ac_categ		tn	

union all	

select	('min.df_acsl_gr') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_acsl_gr		tn	

union all	

select	('min.df_acyear') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_acyear		tn	

union all	

select	('min.df_agent') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_agent		tn	

union all	

select	('min.df_agent_rate') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_agent_rate		tn	

union all	

select	('min.df_consignee') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_consignee		tn	

union all	

select	('min.df_contract') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_contract		tn	

union all	

select	('min.df_cost') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_cost		tn	

union all	

select	('min.df_destination') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_destination		tn	

union all	

select	('min.df_doc') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_doc		tn	

union all	

select	('min.df_financer') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_financer		tn	

union all	

select	('min.df_godown') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_godown		tn	

union all	

select	('min.df_item') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_item		tn	

union all	

select	('min.df_matl_desc') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_matl_desc		tn	

union all	

select	('min.df_matl_type') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_matl_type		tn	

union all	

select	('min.df_mill') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_mill		tn	

union all	

select	('min.df_rate') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_rate		tn	

union all	

select	('min.df_rate_categ') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_rate_categ		tn	

union all	

select	('min.df_repr_categ') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_repr_categ		tn	

union all	

select	('min.df_site') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_site		tn	

union all	

select	('min.df_tds_surch') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_tds_surch		tn	

union all	

select	('min.df_veh_exp_grp') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_veh_exp_grp		tn	

union all	

select	('min.df_vehicle') as tab_name,
			(count(*)) as no_rows,
			(tn.co_ix) as co_ix
from		min.df_vehicle		tn	
group by tn.co_ix	

union all	

select	('min.df_vehtype') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_vehtype		tn	

union all	

select	('min.df_co') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_co		tn	

union all	

select	('min.df_co_group') as tab_name,
			(count(*)) as no_rows,
			(null) as co_ix
from		min.df_co_group		tn	


;	 
