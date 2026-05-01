drop table min.tmp_daily_summ
;
create table min.tmp_daily_summ
( 	session_id					numeric(18,0),
	curry_ix						numeric(18,0),
	purch_open_bal				numeric(15,2),
	sale_open_bal				numeric(15,2),
	curry_purch_pub			numeric(15,2),
	curry_purch_ad				numeric(15,2),
	curry_purch_ffmc			numeric(15,2),
	curry_purch_rmc			numeric(15,2),
	curry_purch_abroad		numeric(15,2),
	curry_sale_pub				numeric(15,2),
	curry_sale_ad				numeric(15,2),
	curry_sale_ffmc			numeric(15,2),
	curry_sale_abroad			numeric(15,2),
);

drop table min.tmp_month_summ
;
create table min.tmp_month_summ
( 	session_id					numeric(18,0),
	curry_ix						numeric(18,0),
	purch_tc						numeric(15,2),
	sale_btq_tc					numeric(15,2),
	sale_bq_tc					numeric(15,2),
	sale_lerms_tc				numeric(15,2),
	purch_cn						numeric(15,2),
	sale_btq_cn					numeric(15,2),
	sale_bq_cn					numeric(15,2),
	sale_lerms_cn				numeric(15,2),
	purch_tc_val				numeric(15,2),
	sale_btq_tc_val			numeric(15,2),
	sale_bq_tc_val				numeric(15,2),
	sale_lerms_tc_val			numeric(15,2),
	purch_cn_val				numeric(15,2),
	sale_btq_cn_val			numeric(15,2),
	sale_bq_cn_val				numeric(15,2),
	sale_lerms_cn_val			numeric(15,2),
	);