select mc.link_mcust_ix, mc.mcust_ix, mc.mcust_name, mc.visit_date
	from min.tr_mcust mc
	order by 1, 4, 2
	;

select mc.link_mcust_ix, mc.mcust_ix, mc.mcust_name, mc.visit_date
	from min.tr_mcust mc
	where mc.mcust_ix = min.f_latest_mcust_ix( mc.link_mcust_ix )
	order by 1, 4, 2
;