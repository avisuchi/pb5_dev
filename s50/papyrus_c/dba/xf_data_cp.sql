//header 
drop table min.xf_mkt_inv_hdr;

create table min.xf_mkt_inv_hdr(

		a_txnid         						integer        NOT NULL ,
		invoice_no         					varchar(12) 	NOT NULL ,
		invoice_date         				datetime       NOT NULL ,
		dc_no         							integer        NOT NULL ,
		invoice_time         				numeric(5, 2) 	NOT NULL ,
		soc_ma_no         					varchar(12) 	NULL ,
		soc_date         						datetime       NULL ,
		m44_customer_code         			varchar(5) 		NOT NULL ,
		due_date         						datetime       NOT NULL ,
		m40_transporter_code         		varchar(6) 		NOT NULL ,
		dlv_address1         				varchar(50) 	NOT NULL ,
		dlv_address2         				varchar(50) 	NULL ,
		dlv_m49_city_code         			varchar(6) 		NULL ,
		dlv_pin         						varchar(15) 	NULL ,
		road_rail_flag         				varchar(4) 		NOT NULL ,
		truck_no         						varchar(30) 	NULL ,
		wb_book_no         					varchar(10) 	NOT NULL ,
		wb_slno         						integer        NOT NULL ,
		lr_rr_details         				varchar(50) 	NULL ,
		mod_vat_flag         				bit         	NOT NULL ,
		insurance_flag         				bit         	NOT NULL ,
		freight_rate         				numeric(5, 2) 	NOT NULL ,
		excise_rate         					numeric(5, 2) 	NOT NULL ,
		st_inv_no         					varchar(6) 	NULL ,
		total_weight         				numeric(12, 4) NOT NULL ,
		gross_amount         				numeric(12, 2) NOT NULL ,
		net_amount         					numeric(18, 0) NOT NULL ,
		freight_amount         				numeric(9, 2) 	NOT NULL ,
		tot_excise_duty         			numeric(9, 2) 	NOT NULL ,
		advance_pay         					numeric(9, 2) 	NOT NULL ,
		pla_rg_flag         					varchar(1) 		NOT NULL ,
		pla_rg_slno         					varchar(6) 		NULL ,
		cess_flag         					varchar(1) 		NULL ,
		cess_amount         					numeric(18, 0) NOT NULL ,
		sales_tax_percent         			numeric(5, 0) 	NOT NULL ,
		sales_tax_amt         				numeric(9, 2) 	NOT NULL ,
		cg_form_no         					varchar(15) 	NULL ,
		cg_form_date         				datetime       NULL ,
		cg_sl_no         						varchar(15) 	NULL ,
		e1_form_no         					varchar(15) 	NULL ,
		e1_form_date         				datetime       NULL ,
		excise_flag         					char(1) 		NULL ,
		insurance_amount         			numeric(6, 0) 	NOT NULL ,
		last_cg_form_date_modified       datetime       NULL ,
		last_date_modified         		datetime       NOT NULL ,
		last_user_modified         		varchar(5) 		NOT NULL ,
		m52_sale_type         				varchar(5) 		NULL ,
		year_id         						integer        NOT NULL ,
		remarks         						varchar(500) 	NULL ,
		m33_product_group_code         	varchar(4) 		NULL ,
		cd_rate         						numeric(18, 2) NOT NULL ,
		cd_amount         					numeric(18, 2) NOT NULL ,
		m50_machine_code         			char(1) 		NOT NULL ,
		f_rebate         						numeric(18, 2) NOT NULL ,
		f_rebate_amount         			numeric(18, 2) NOT NULL ,
		cd_flag         						bit         	NOT NULL ,
		incidental_charges         		numeric(18, 0) NOT NULL ,
		incidental_charges_amount        numeric(18, 2) NOT NULL ,
		assess_value         				numeric(18, 2) NULL ,
		sp_discount         					numeric(18, 0) NOT NULL ,
		sp_discount_amount         		numeric(18, 2) NOT NULL ,
		sp_discount2         				numeric(18, 0) NOT NULL ,
		sp_discount_amount2         		numeric(18, 2) NOT NULL ,
		f_rebate_flag         				bit         	NOT NULL ,
		m51_rt12_group_code         		char(3) 			NOT NULL ,
		a_discount_rate_header         	numeric(18, 2) NOT NULL ,
		a_discount_amount_header         numeric(18, 2) NOT NULL 
); 

grant all on  min.xf_mkt_inv_hdr to min_user;

//Details
drop table min.xf_mkt_inv_dtl;

create table min.xf_mkt_inv_dtl(		
		
		a_txnid     				integer     	NOT NULL ,
		invoice_rowno     		integer     	NOT NULL ,
		soc_ma_no     				varchar(50)  	NOT NULL ,
		soc_ma_rowno     			integer     	NOT NULL ,
		m35_product_code     	varchar(7)  	NOT NULL ,
		product_shade     		varchar(20)  	NULL ,
		product_size1     		numeric(9, 2) 	NOT NULL ,
		product_size2     		numeric(9, 2) 	NULL ,
		excise_flag     			bit     			NOT NULL ,
		start_pckno     			varchar (9)  	NOT NULL ,
		end_pckno     				varchar (9)  	NOT NULL ,
		quantity     				numeric(12, 4) NOT NULL ,
		rate     					numeric(9, 0) 	NOT NULL ,
		tot_weight     			numeric(12, 4) NOT NULL ,
		discount     				numeric(9, 2) 	NOT NULL ,
		add_discount     			numeric(9, 2) 	NOT NULL ,
		freight_amt     			numeric(9, 2) 	NOT NULL ,
		year_of_production     	varchar (2)  	NOT NULL ,
		packets     				integer     	NOT NULL ,
		row_amount     			numeric(12, 2) NOT NULL ,
		row_assess_value_pmt    numeric(12, 2) NOT NULL ,
		row_assess_value     	numeric(12, 2) NOT NULL ,
		row_ed     					numeric(12, 2) NOT NULL ,
		row_cess     				numeric(12, 2) NOT NULL ,
		a_discount_rate     		numeric(18, 2) NOT NULL ,
		a_discount_amount     	numeric(18, 2) NOT NULL 

);


grant all on  min.xf_mkt_inv_dtl to min_user;


		
