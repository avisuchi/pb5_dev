alter table min.tr_itrn_color add(tot_qnty numeric (10,3));
alter table min.tr_itrn add(grn_qnty numeric (10,3));

update min.tr_itrn_color
	set tot_qnty = isnull(qnty_1,0)
					+  isnull(qnty_2,0)
					+  isnull(qnty_3,0)
					+  isnull(qnty_4,0)
					+  isnull(qnty_5,0)
					+  isnull(qnty_6,0)
					+  isnull(qnty_7,0)
					+  isnull(qnty_8,0)
					+  isnull(qnty_9,0)
	where tot_qnty is null;



update min.tr_itrn i, min.tr_itrn_color c
	set i.grn_qnty = isnull(i.grn_qnty,0) + isnull(c.tot_qnty,0)
	where i.itrn_ix = c.itrn_ix;

commit ;