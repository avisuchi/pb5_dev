CREATE TABLE min.menu (
	menu_ix decimal(16, 0),
	parent_menu_ix decimal(16, 0),
	item char(50),
	description char(50),
	window char(50),
	parm char(50),
	appl_id char(50));
INSERT INTO min.min.menu VALUES (
	1,
	3,
	'Menu Update',
	NULL,
	'w_menu_up_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	2,
	NULL,
	'Minisoft House Keeping',
	NULL,
	NULL,
	NULL,
	'99');
INSERT INTO min.menu VALUES (
	3,
	2,
	'Minisoft Internal',
	NULL,
	NULL,
	NULL,
	'90');
INSERT INTO min.menu VALUES (
	4,
	NULL,
	'Financial Accounting',
	NULL,
	NULL,
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	5,
	4,
	'FA - > Data Entry',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	6,
	4,
	'FA - > Reports',
	'Indicative Financial Accounting Reports',
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	7,
	33,
	'Company Information',
	NULL,
	'w_df_co_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	8,
	5,
	'Account Head Information',
	NULL,
	'w_df_ac_1',
	NULL,
	'03');
INSERT INTO min.menu VALUES (
	9,
	5,
	'Prime Book Information',
	NULL,
	'w_df_pb_1',
	NULL,
	'05');
INSERT INTO min.menu VALUES (
	10,
	5,
	'Vouchers Entry',
	NULL,
	'w_tr_fa_1',
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	11,
	6,
	'Cash / Bank Book ( Detailed )',
	NULL,
	'w_ac_cb',
	NULL,
	'04');
INSERT INTO min.menu VALUES (
	12,
	6,
	'Cash / Bank Book ( Abbr. )',
	NULL,
	'w_ac_cb_abbr',
	NULL,
	'03');
INSERT INTO min.menu VALUES (
	13,
	6,
	'Ledgers ( Detailed )',
	NULL,
	'w_ac_ledger',
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	14,
	6,
	'Ledgers ( Abbr. )',
	NULL,
	'w_ac_ledger_abbr',
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	15,
	6,
	'Trial Balance',
	NULL,
	'w_ac_trial',
	NULL,
	'15');
INSERT INTO min.menu VALUES (
	16,
	6,
	'Loan Confirmation',
	NULL,
	'w_ac_ledger_loanconf',
	NULL,
	'10');
INSERT INTO min.menu VALUES (
	17,
	5,
	'Bank Reconcilation Worksheet',
	NULL,
	'w_ac_b_brs_1',
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	18,
	5,
	'Costing Information',
	NULL,
	'w_df_cost_1',
	NULL,
	'06');
INSERT INTO min.menu VALUES (
	19,
	5,
	'A/c Sub.Ledger  Information',
	NULL,
	'w_df_acsl_gr_1',
	NULL,
	'04');
INSERT INTO min.menu VALUES (
	20,
	6,
	'Prime Book ( Journal )',
	NULL,
	'w_pb_jrnl',
	NULL,
	'05');
INSERT INTO min.menu VALUES (
	21,
	33,
	'A/C Year Information',
	NULL,
	'w_df_acyear_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	22,
	6,
	'B.R.S.  Report',
	NULL,
	'w_ac_b_brs_report_1',
	NULL,
	'09');
INSERT INTO min.menu VALUES (
	23,
	6,
	'Costing Report (Detail)',
	NULL,
	'w_co_cost_exp_detail',
	NULL,
	'14');
INSERT INTO min.menu VALUES (
	24,
	6,
	'Costing Report (Summary)',
	NULL,
	'w_co_cost_exp_summ',
	NULL,
	'13');
INSERT INTO min.menu VALUES (
	25,
	6,
	'Daily Closing Balance',
	NULL,
	'w_daily_clo_bal',
	NULL,
	'12');
INSERT INTO min.menu VALUES (
	26,
	6,
	'Outstanding statement',
	NULL,
	'w_outst_aged',
	NULL,
	'07');
INSERT INTO min.menu VALUES (
	27,
	6,
	'Outstanding History',
	NULL,
	'w_outst_aged',
	NULL,
	'08');
INSERT INTO min.menu VALUES (
	28,
	3,
	'Execute SQL Commands',
	NULL,
	'w_exec_sql',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	29,
	6,
	'Closing Balance Between Dates',
	NULL,
	'w_clo_bal',
	NULL,
	'11');
INSERT INTO min.menu VALUES (
	30,
	6,
	'Cash Flow Statement',
	NULL,
	'w_cash_flow',
	NULL,
	'06');
INSERT INTO min.menu VALUES (
	31,
	6,
	'Statement of Accounts',
	NULL,
	'w_acgr_bal_stmt',
	NULL,
	'16');
INSERT INTO min.menu VALUES (
	32,
	33,
	'Sale Tax Information',
	NULL,
	'w_df_stax_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	33,
	NULL,
	'House Keeping',
	NULL,
	NULL,
	NULL,
	'10');
INSERT INTO min.menu VALUES (
	34,
	3,
	'Constant Information',
	NULL,
	'w_df_const_1',
	NULL,
	NULL);
