//drop table min.ti_cn_value ;
//
//CREATE TABLE min.ti_cn_value
//(
//	cn_value_ix 		numeric(18,0) NOT NULL,
//	purch_detl_ix     numeric(18,0) NOT NULL ,
//	sale_detl_ix    	numeric(18,0) NOT NULL ,		
//	examt 				numeric(15,2) NULL,
//	exrate				numeric(8,3)  NULL,
//	examt_value			numeric(15,2) NULL,
//	sale_dt				date,
//	sale_docno			varchar(20),
//	purch_dt				date,
//	purch_docno			varchar(20),
//	co_ix					numeric(18,0) NOT NULL references min.df_co (co_ix),
//	currency_ix			numeric(18,0) NOT NULL references min.df_currency (currency_ix),
//	method				varchar(10)   null,
//	PRIMARY KEY (cn_value_ix)
//) ;
//
//grant all on min.ti_cn_value to min_user;
//
//create index purch_detl_ix on min.ti_cn_value(purch_detl_ix);
//
//create index sale_detl_ix on min.ti_cn_value(sale_detl_ix);

drop table min.tmp_cn_value ;

CREATE TABLE min.tmp_cn_value
(
	session_id	 		numeric(18,0) NOT NULL,
	purch_detl_ix     numeric(18,0) NOT NULL ,
	sale_detl_ix    	numeric(18,0) ,		
	examt 				numeric(15,2) NULL,
	exrate				numeric(8,3)  NULL,
	examt_value			numeric(15,2) NULL,
	sale_dt				date,
	sale_docno			varchar(20),
	purch_dt				date,
	purch_docno			varchar(20),
	co_ix					numeric(18,0) ,
	currency_ix			numeric(18,0)
) ;

grant all on min.tmp_cn_value to min_user;

