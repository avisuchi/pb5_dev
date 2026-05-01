CREATE TABLE menu_updt (
	menu_ix decimal(16, 0),
	parent_menu_ix decimal(16, 0),
	item char(50),
	description char(50),
	window char(50),
	parm char(50),
	appl_id char(50));
INSERT INTO menu_updt VALUES (
	1100058499,
	1100174152,
	'Stform Due Letter',
	NULL,
	'w_stform_due_letter',
	NULL,
	NULL);
INSERT INTO menu_updt VALUES (
	1100058500,
	1100174152,
	'Stform Issue List',
	NULL,
	'w_stform_issue_list',
	NULL,
	NULL);
INSERT INTO menu_updt VALUES (
	1100058498,
	1000000009,
	'Stform Issue/Receipt Entry',
	NULL,
	'w_tr_stform_1',
	NULL,
	NULL);
INSERT INTO menu_updt VALUES (
	1100058502,
	1100174152,
	'Stform Receipt List',
	NULL,
	'w_stform_receipts_list',
	NULL,
	NULL);
INSERT INTO menu_updt VALUES (
	1100058501,
	1100174152,
	'Stform Receivable',
	NULL,
	'w_stform_rcvbl',
	NULL,
	NULL);
