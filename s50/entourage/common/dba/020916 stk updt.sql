No. 1 = 975 rows (Issue to kitchen)
================
select count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  

from min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix
and it.stock_mnt = 1 
and tt.qnty > 0 
order by 1;


update 
min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
set tt.qnty = - tt.qnty 
//count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix
and it.stock_mnt = 1 
and tt.qnty > 0 ;

update 
min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
set tt.qnty = - tt.qnty 
//count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix
and it.stock_mnt = -1 
and tt.qnty < 0 ;


update 
min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
set tt.min_stat = null
//count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix;


update min.ti_itld set narration = null 
where narration = 'From .' or narration = 'To .';


// omit : incorrect 

No. 2 = 0 rows (Return from kitchen to godown)
==============
select 
count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  
from min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix
and ih.cost_ix is null and tt.qnty < 0 
order by 1;


No. 3 = 0 rows (Transfer cases)
==============
select 
count(*)
//it.item_title, tt.qnty, tt.cost_ix, tt.min_mid, tt.narration  
from min.ti_itld tt, min.df_item it, min.tr_issue_detl id, min.tr_issue ih
 where 
 tt.min_mid = 'd_tr_issue_detl_1'
and tt.item_ix = it.item_ix
and tt.ref_ix = id.issue_detl_ix
and id.issue_ix = ih.issue_ix
and ih.from_cost_ix is not null and ih.cost_ix is not null 
order by 1;


alter table min.tr_issue_detl modify itld_ix null;
