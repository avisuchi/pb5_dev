//"Indent/C. Order entry transfer"

create table min.xf_indent_dhr
(
	indent_no varchar(15) null,
	indent_dt date null,
	co_no		 varchar(15) null,
	co_dt		 date null,
	cust_cd	 varchar(4) null,
	deal_cd   varchar(4) null
) ;

create table min.xf_indent_detl
(
	srno_hdr	numeric(10,0) null,
	srno_dtl smallint      null,
	qlty_cd	varchar(4)	  null,
	qnty		numeric(12,2) null
) ;