// window : w_indent_report

alter table	min.df_item	add
(	
	rol_qnty			numeric(18,4)												,
	ord_qnty			numeric(18,4)												
);

update min.df_item
	set min_qnty = max_qnty,
		 max_qnty = min_qnty;
// !do not execute second time

commit ;

//select item_cd, min_qnty, max_qnty from min.df_item;