update min.tr_sale_detl
set purch_detl_ix = pd.purch_detl_ix
from 	min.tr_purch_detl pd,
	min.tr_purch ph, 
	min.tr_sale_detl sd,
	min.tr_sale sh
where 	( sd.tc_preffix = pd.tc_preffix ) and  
	( sd.tc_fr_no >= pd.tc_fr_no ) and  
	( sd.tc_fr_no <= pd.tc_to_no ) and
	( sd.tc_to_no >= pd.tc_fr_no ) and  
	( sd.tc_to_no <= pd.tc_to_no ) and
	( sd.currency_ix = pd.currency_ix ) and
	( sd.sale_ix = sh.sale_ix ) and
	( ph.purch_ix = pd.purch_ix ) and
	( sh.sale_type = 'U' ) and 
	( ph.purch_type <> 'R' )
;


select  pd.purch_detl_ix,ph.docno,sd.purch_detl_ix,sh.docno
from 	min.tr_purch_detl pd,
	min.tr_purch ph, 
	min.tr_sale_detl sd,
	min.tr_sale sh
where 	( sd.tc_preffix = pd.tc_preffix ) and  
	( sd.tc_fr_no >= pd.tc_fr_no ) and  
	( sd.tc_fr_no <= pd.tc_to_no ) and
	( sd.tc_to_no >= pd.tc_fr_no ) and  
	( sd.tc_to_no <= pd.tc_to_no ) and
	( sd.currency_ix = pd.currency_ix ) and
	( sd.sale_ix = sh.sale_ix ) and
	( ph.purch_ix = pd.purch_ix ) and
	( sh.sale_type = 'U' ) and 
	( ph.purch_type <> 'R' )
order by ph.docno



update min.tr_purch_detl
set sale_detl_ix = sd.sale_detl_ix
from 	min.tr_purch_detl pd,
	min.tr_purch ph, 
	min.tr_sale_detl sd,
	min.tr_sale sh
where 	( pd.tc_preffix = sd.tc_preffix ) and  
	( pd.tc_fr_no >= sd.tc_fr_no ) and  
	( pd.tc_fr_no <= sd.tc_to_no ) and
	( pd.tc_to_no >= sd.tc_fr_no ) and  
	( pd.tc_to_no <= sd.tc_to_no ) and
	( sd.currency_ix = pd.currency_ix ) and
	( sd.sale_ix = sh.sale_ix ) and
	( ph.purch_ix = pd.purch_ix ) and
	( sh.sale_type <> 'U' ) and 
	( ph.purch_type = 'R' )
;

select  pd.purch_detl_ix,ph.docno,sd.purch_detl_ix,sh.docno
from 	min.tr_purch_detl pd,
	min.tr_purch ph, 
	min.tr_sale_detl sd,
	min.tr_sale sh
where 	( pd.tc_preffix = sd.tc_preffix ) and  
	( pd.tc_fr_no >= sd.tc_fr_no ) and  
	( pd.tc_fr_no <= sd.tc_to_no ) and
	( pd.tc_to_no >= sd.tc_fr_no ) and  
	( pd.tc_to_no <= sd.tc_to_no ) and
	( sd.currency_ix = pd.currency_ix ) and
	( sd.sale_ix = sh.sale_ix ) and
	( ph.purch_ix = pd.purch_ix ) and
	( sh.sale_type <> 'U' ) and 
	( ph.purch_type = 'R' )
order by ph.docno


