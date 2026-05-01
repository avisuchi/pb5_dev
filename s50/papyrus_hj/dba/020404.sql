create table min.xf_indent
(
	indent_no 		varchar(15) null,
	indent_dt 		date null,
	co_no		 		varchar(15) null,
	co_dt		 		date null,
	deal_cd	 		varchar(4) null,
	mode_of_trns 	varchar(100) null,
	qlty_mill_cd 	varchar(15) null,
	size1			 	numeric(6,2) null,
	size2			 	numeric(6,2) null,
	gsm			 	numeric(4,0) null,
	ream_wt		 	numeric(8,3) null,
	qnty			 	numeric(12,2) null,
	qlty_ix			numeric(20,0) null,
	indent_detl_ix numeric(20,0) null,
	indent_ix		numeric(20,0) null,
	acyear_ix		numeric(20,0) null ,
	dealer_ix		numeric(20,0) null
);