alter table min.tr_purch add(lr_no  varchar(20),
									  lr_dt	date,
									  ord_no	 varchar(20),
									  ord_dt	date);


alter table min.tr_purch add(lorry_no  varchar(50),
									  transporter varchar(500));