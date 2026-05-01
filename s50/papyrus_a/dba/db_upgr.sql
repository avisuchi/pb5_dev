alter table min.tr_inchal_st add (oct_stmt_no varchar(30),oct_duty numeric(13,3));
INSERT INTO min.menu VALUES (
	10001,
	3,
	'Updating Inword Challan',
	NULL,
	'w_tr_inchal_rx_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10002,
	18,
	'Stock Transfer from HO To Branch',
	NULL,
	'w_rcpt_reg_mum',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10003,
	19,
	'Despatches Qlty Wise',
	NULL,
	'w_disp_reg_qlty_wise',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10004,
	19,
	'Sales Statement ( Qlty GSM Wise)',
	NULL,
	'w_sales_qlty_gsm_summ',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10005,
	19,
	'CO Wise CST Despatches',
	NULL,
	'w_co_wise_cst_offtk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10006,
	18,
	'Stock Ledger ( Date Wise )',
	NULL,
	'w_stk_ledger_dt_wise',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	10007,
	19,
	'Delivery Challan Register',
	NULL,
	'w_dely_chal_reg',
	NULL,
	NULL);
