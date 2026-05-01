create table r$_sales_cp
(	session_id				number(12,0),
	co_ix						number(12,0),
	item_ix					number(18,0),
	cp							number(14,2)
);

grant all on r$_sales_cp to min_user;

create index sales_cp_I1 on r$_sales_cp( item_ix );

//drop table min.r$_sales_cp;
