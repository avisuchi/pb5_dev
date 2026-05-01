Drop table min.menu ;

CREATE TABLE min.menu (
	menu_ix decimal(16, 0),
	parent_menu_ix decimal(16, 0),
	item char(50),
	description char(50),
	window char(50),
	parm char(50),
	appl_id char(50));

GRANT ALL ON MIN.MENU TO MIN_USER;

INSERT INTO min.menu VALUES (
	110,
	19,
	'Sales Summary (Customer Wise)',
	'',
	'w_party_sales_stmt',
	'',
	'');
INSERT INTO min.menu VALUES (
	111,
	19,
	'Sales Summary (Cust/Qlty Wise) ',
	'',
	'w_sales_cust_qlty',
	'',
	'');
INSERT INTO min.menu VALUES (
	515000000000,
	6,
	'~Menu update',
	'To Update Menu',
	'w_menu_up_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000003,
	2,
	'Quality Information',
	NULL,
	'w_df_qlty_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000004,
	3,
	'Inward Challan (ST)',
	NULL,
	'w_tr_inchal_st_1',
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	517000000011,
	2,
	'Quality Group Information',
	NULL,
	'w_df_qlty_group_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000038,
	4,
	'Company Information',
	NULL,
	'w_df_co_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000039,
	4,
	'Account Year Info',
	NULL,
	'w_df_acyear_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	1,
	NULL,
	'Paper Billing',
	NULL,
	NULL,
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	2,
	1,
	'Master Entry',
	NULL,
	NULL,
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	3,
	1,
	'Transaction Entry',
	NULL,
	NULL,
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	517000000051,
	4,
	'Godown Information',
	NULL,
	'w_df_godown_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000052,
	2,
	'Enter Holiday Dates',
	NULL,
	'w_df_holi_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	4,
	NULL,
	'House Keeping',
	NULL,
	NULL,
	NULL,
	'04');
INSERT INTO min.menu VALUES (
	5,
	NULL,
	'Minisoft Housekeeping',
	NULL,
	NULL,
	NULL,
	'99');
INSERT INTO min.menu VALUES (
	6,
	5,
	'~Minisoft Internal',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000056,
	6,
	'Constant Values',
	NULL,
	'w_df_min_constant_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000057,
	2,
	'Customer Group Info',
	NULL,
	'w_df_cust_group_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000058,
	2,
	'Quality Description',
	NULL,
	'w_df_qlty_desc_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000059,
	2,
	'Sales Tax Information',
	NULL,
	'w_df_st_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000078,
	2,
	'Customer Information',
	NULL,
	'w_df_cust_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000079,
	3,
	'Delivery Advice',
	NULL,
	'w_tr_dely_1',
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	517000000159,
	9,
	'Customer List',
	NULL,
	'w_cust_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000230,
	9,
	'Quality Master List',
	NULL,
	'w_qlty_master_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000101001,
	11,
	'Bank Paying Slip (Dr Notes - SBI)',
	'Bank Paying Slip for Debit notes in SBI format',
	'w_pay_slip_drnt_sbi',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	7,
	NULL,
	'Financial Accounting',
	NULL,
	NULL,
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	517000000242,
	6,
	'FA Posting Info',
	NULL,
	'w_df_fa_post_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000243,
	10,
	'Accounts Head Information',
	NULL,
	'w_df_ac_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000244,
	4,
	'Prime Book Information',
	NULL,
	'w_df_pb_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000245,
	12,
	'Accounts Ledgers',
	NULL,
	'w_ac_ledger',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000246,
	12,
	'Prime Book ( Journal )',
	NULL,
	'w_pb_jrnl',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000247,
	3,
	'Invoice Entry',
	NULL,
	'w_tr_inv_1',
	NULL,
	'03');
INSERT INTO min.menu VALUES (
	517000000435,
	19,
	'Sales Register',
	NULL,
	'w_sls_reg_delhi',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000438,
	22,
	'Sales Tax Register',
	NULL,
	'w_stax_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000524,
	22,
	'Excise Register',
	NULL,
	'w_excise_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000525,
	20,
	'Off Take Statement (Group wise)',
	NULL,
	'w_offtk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000687,
	17,
	'Receipt Entry (ST)',
	NULL,
	'w_tr_rcpt_st_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000688,
	3,
	'Opening Balance (ST)',
	NULL,
	'w_tr_opbl_1',
	NULL,
	'11');
INSERT INTO min.menu VALUES (
	517000000689,
	15,
	'Debit Note',
	NULL,
	'w_tr_drnt_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000690,
	3,
	'Credit Note',
	NULL,
	'w_tr_crnt_1',
	NULL,
	'06');
INSERT INTO min.menu VALUES (
	8,
	1,
	'Reports',
	NULL,
	NULL,
	NULL,
	'04');
INSERT INTO min.menu VALUES (
	517000000900,
	18,
	'Goods Received Register',
	NULL,
	'w_rcpt_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000901,
	18,
	'Stock-in-transit',
	NULL,
	'w_stk_in_trnsit_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000902,
	18,
	'Stock-in-hand (LR-wise)',
	NULL,
	'w_stk_inhand_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000903,
	3,
	'Sales Tax form receipt/Issue',
	NULL,
	'w_tr_stform_1',
	NULL,
	'10');
INSERT INTO min.menu VALUES (
	517000000905,
	22,
	'Stform Recpt List',
	NULL,
	'w_stform_receipts_list',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000000906,
	22,
	'Stform due letter',
	NULL,
	'w_stform_due_letter',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000001324,
	17,
	'Receipt Entry (CST)',
	NULL,
	'w_tr_rcpt_cst_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000001325,
	3,
	'CST Data Entry',
	NULL,
	'w_tr_cst_bill_1',
	NULL,
	'09');
INSERT INTO min.menu VALUES (
	517000003399,
	6,
	'Interest Slabs',
	NULL,
	'w_df_intt_slab_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003400,
	15,
	'Debit Notes Generation (cash disc recovery)',
	NULL,
	'w_intt_drnt_gen',
	'C',
	NULL);
INSERT INTO min.menu VALUES (
	517000003409,
	10,
	'Voucher Entry',
	NULL,
	'w_tr_fa_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003410,
	21,
	'Out Standing Statement(CST)',
	NULL,
	'w_outstnd_stmt_cst',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003411,
	21,
	'Out Standing Statement(ST)',
	NULL,
	'w_outstnd_stmt_st',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	9,
	1,
	'Listing',
	NULL,
	NULL,
	NULL,
	'05');
INSERT INTO min.menu VALUES (
	10,
	7,
	'Entry Screen',
	NULL,
	NULL,
	NULL,
	'01');
INSERT INTO min.menu VALUES (
	517000003415,
	20,
	'Offtake Statement (M/c catg-wise)',
	NULL,
	'w_qlty_cat_offtk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003416,
	20,
	'Offtake Statement (Monthly)',
	NULL,
	'w_offtk_stmt_monthly',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	11,
	1,
	'Documents Printout',
	NULL,
	NULL,
	NULL,
	'03');
INSERT INTO min.menu VALUES (
	517000003524,
	15,
	'Debit Note Generation (22% & 26%)',
	NULL,
	'w_intt_drnt_gen',
	'O',
	NULL);
INSERT INTO min.menu VALUES (
	517000003525,
	15,
	'Debit Note Printing (cash disc recovery)',
	NULL,
	'w_cd_wrbk_drnt_prn',
	'',
	NULL);
INSERT INTO min.menu VALUES (
	517000003526,
	15,
	'Debit Note Printing (22% & 26%)',
	NULL,
	'w_ovdue_intt_drnt_prn',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003532,
	12,
	'Cash Bank Book',
	'Cash & Bank book Printing',
	'w_ac_cb',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003540,
	12,
	'Trial Balance',
	NULL,
	'w_ac_trial',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003541,
	18,
	'Stock Statement (Summary)',
	NULL,
	'w_stk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003545,
	12,
	'Cash Flow',
	NULL,
	'w_cash_flow',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003546,
	21,
	'Realisation Statement (ST)',
	NULL,
	'w_rlsn_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003547,
	21,
	'Realisation Statement (CST)',
	NULL,
	'w_rlsn_stmt_cst',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003548,
	11,
	'Bank Paying Slip (CST-SBI)',
	NULL,
	'w_pay_slip_cst_sbi',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003549,
	11,
	'Bank Paying Slip (ST-SBI)',
	NULL,
	'w_pay_slip_st_sbi',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003550,
	11,
	'Bank Paying Slip (ST-VB)',
	NULL,
	'w_pay_slip_st_vb',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003551,
	11,
	'Bank Paying Slip (CST-VB)',
	NULL,
	'w_pay_slip_cst_vb',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003565,
	18,
	'Stock Ledger',
	NULL,
	'w_stk_ledger',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003610,
	15,
	'Debit Note Deletion (Interest D/N)',
	NULL,
	'w_intt_drnt_del',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003651,
	3,
	'Indent Entry',
	NULL,
	'w_tr_indent_1',
	NULL,
	'12');
INSERT INTO min.menu VALUES (
	517000003665,
	22,
	'Sales Tax Forms Receivable',
	NULL,
	'w_stform_rcvbl',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003666,
	12,
	'Accounts Head List',
	NULL,
	'w_df_ac_cd_list_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003668,
	19,
	'Unbilled Delivery stmt',
	NULL,
	'w_unbilled_da_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	12,
	7,
	'FA-Outputs',
	'Financial Accounting Outputs',
	NULL,
	NULL,
	'02');
INSERT INTO min.menu VALUES (
	517000003674,
	18,
	'Pending Indent List (ST)',
	NULL,
	'w_pend_indent_st',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003675,
	18,
	'Pending Indent List (CST)',
	NULL,
	'w_pend_indent_st',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	13,
	NULL,
	'Transfer Data',
	NULL,
	'',
	NULL,
	'03');
INSERT INTO min.menu VALUES (
	517000003677,
	13,
	'Data Sending',
	NULL,
	'w_xf_data',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003678,
	13,
	'Data Receiving',
	NULL,
	'w_rx_data',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000003816,
	6,
	'Execute SQL Commands',
	NULL,
	'w_exec_sql',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	517000005014,
	4,
	'user entry',
	NULL,
	'w_user_mnt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000003495,
	4,
	'Update Incoming Ledger Types',
	NULL,
	'w_xf_inv_led_type_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000004062,
	3,
	'Credit Note Gen (For F.R.)',
	NULL,
	'w_rbt_crnt_gen',
	NULL,
	'07');
INSERT INTO min.menu VALUES (
	518000004063,
	3,
	'Credit Note Del  (For F.R.)',
	NULL,
	'w_rbt_crnt_del',
	NULL,
	'08');
INSERT INTO min.menu VALUES (
	518000004091,
	10,
	'Sub Ledger Code',
	NULL,
	'w_df_party_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000004095,
	18,
	'Consolidated Stock Statement',
	NULL,
	'w_summ_stk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000004096,
	22,
	'Goods Received Register (For F Form)',
	NULL,
	'w_rcpt_reg_summ',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000015355,
	15,
	'Debit Note Register',
	NULL,
	'w_dr_note_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000015356,
	21,
	'Credit Note Register',
	NULL,
	'w_cr_note_reg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	14,
	NULL,
	'Financial Accounting (Internal)',
	'This only to maintain Dealer''s Ledger',
	NULL,
	NULL,
	'05');
INSERT INTO min.menu VALUES (
	518000030109,
	14,
	'Prime Book Information',
	NULL,
	'w_df_pb_z_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000030110,
	14,
	'A/c Head Information',
	NULL,
	'w_df_ac_z_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000030111,
	14,
	'Dealer''s Ledger',
	NULL,
	'w_ac_ledger_z',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000030226,
	14,
	'A/c Subledger Group',
	NULL,
	'w_df_acsl_gr_z_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000030233,
	23,
	'Daily Consolidated O/s Stmt',
	'',
	'w_dlr_outstnd_stmt_st',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000046978,
	16,
	'Debit Note Entry',
	NULL,
	'w_tr_drnt_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000046987,
	17,
	'Receipt  Entry (Dr notes)',
	NULL,
	'w_tr_rcpt_drnt_1',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000047014,
	16,
	'Debit Note Generation (22% & 26%)',
	NULL,
	'w_intt_drnt_gen_2',
	'O',
	NULL);
INSERT INTO min.menu VALUES (
	518000047016,
	16,
	'Debit Notes Generation (Cash Disc Recovery) ',
	NULL,
	'w_intt_drnt_gen_2',
	'C',
	NULL);
INSERT INTO min.menu VALUES (
	518000047018,
	16,
	'Debit Note Deletion (Interest D/N)',
	NULL,
	'w_intt_drnt_gen_del_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000047883,
	21,
	'OutStanding Stmt (Debit Notes)',
	'Outstanding details for both ST & CST Dr Notes',
	'w_drnt_outstnd_stmt_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000047885,
	21,
	'Dealer''s Ledger  (Dr Notes)',
	NULL,
	'w_dlr_ldg_drnt_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000047887,
	21,
	'Realisation stmt for Dr Notes (ST& CST) ',
	NULL,
	'w_rlsn_stmt_drnt_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	15,
	1,
	'Debit Note Module (old)',
	'',
	NULL,
	NULL,
	'06');
INSERT INTO min.menu VALUES (
	16,
	3,
	'Debit Note Module (latest)',
	'Debit notes maintained through seperate ledger',
	NULL,
	NULL,
	'05');
INSERT INTO min.menu VALUES (
	17,
	3,
	'Receipt Entries',
	'Entry modules for collecting payments ',
	NULL,
	NULL,
	'04');
INSERT INTO min.menu VALUES (
	18,
	8,
	'Stock Reports',
	'Reports related to stock movement',
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	19,
	8,
	'Sales',
	'Outputs related to sales',
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	20,
	8,
	'Offtake Analysis',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	21,
	8,
	'Collection ',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	22,
	8,
	'Sales Tax',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	23,
	8,
	'Summary Reports',
	NULL,
	NULL,
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000050000,
	20,
	'Off Take Statement (Group wise) /ST',
	' ',
	'w_offtk_st_stmt',
	'',
	'');
INSERT INTO min.menu VALUES (
	518000050001,
	20,
	'Offtake Statement (M/c catg-wise)/ST',
	' ',
	'w_qlty_cat_st_offtk_stmt',
	'',
	'');
INSERT INTO min.menu VALUES (
	518000050002,
	20,
	'Offtake Statement (Monthly)/ST',
	' ',
	'w_offtk_st_stmt_monthly',
	'',
	'');
INSERT INTO min.menu VALUES (
	518000050003,
	18,
	'Good Despatch Register',
	' ',
	'w_desp_reg_summ',
	'',
	'');
INSERT INTO min.menu VALUES (
	518000100983,
	20,
	'Offtake Statement (ST & CST)',
	'Quantity of ST & CST are in seperate column',
	'w_st_cst_offtk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100985,
	23,
	'Outdtanding Statement (Summary)',
	NULL,
	'w_dlr_outstnd_stmt_st_summ',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100987,
	23,
	'Sales Register (Summary)',
	NULL,
	'w_sls_reg_summ',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100989,
	23,
	'Sales Tax  Register (Summary)',
	NULL,
	'w_stax_reg_summ',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100991,
	23,
	'Closing Stock',
	NULL,
	'w_clo_stk_stmt',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100993,
	11,
	'Debit Note Printing (Cash Disc Recovery)',
	NULL,
	'w_cd_wrbk_drnt_prn_2',
	'',
	NULL);
INSERT INTO min.menu VALUES (
	518000100995,
	11,
	'Debit Note Printing (22% & 26%)',
	NULL,
	'w_ovdue_intt_drnt_prn_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100997,
	21,
	'Dealer''s Ledger ',
	NULL,
	'w_dlr_ldg',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000100999,
	21,
	'Debit Note Register',
	NULL,
	'w_dr_note_reg_2',
	NULL,
	NULL);
INSERT INTO min.menu VALUES (
	518000101003,
	11,
	'Bank Paying Slip (Dr Notes - VB)',
	'Bank Paying Slip for Debit notes in VB format',
	'w_pay_slip_drnt_vb',
	NULL,
	NULL);

COMMIT ;
