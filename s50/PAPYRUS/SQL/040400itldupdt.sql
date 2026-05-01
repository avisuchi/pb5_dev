update min.ti_itld it,min.tr_purch_detl o 
		set it.value = (select ((max(pm.net_amt) / sum(pd.qnty)) * o.qnty ) from
			min.tr_purch pm ,min.tr_purch_detl pd where
			pd.purch_ix = pm.purch_ix and o.purch_ix = pm.purch_ix 
			group by pm.purch_ix )
where it.itld_ix = o.itld_ix and
		it.min_mid = 'd_tr_purch_1';

ALTER TABLE min.ti_itld ADD( wt_rate numeric(12,2) NULL,
       wt_value numeric(12,2) NULL);
	