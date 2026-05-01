// Columns To Be Added
// ===================
		
//alter table min.tr_agrmnt
//	add foreign key dlr_cust_ix (dlr_cust_ix)	
//		references min.df_cust (cust_ix)
//;

//alter table	min.tr_fa_detl				
//add	
//(	
//	instl_detl				varchar(100)							
//);		

//alter table	min.df_fd						
//add	
//(	
//	prev_fd_ix			numeric(18,0)								
//);		


//=======================================


////29th march 2001
//
//alter table	min.df_area						
//add	
//(	
//	fldoff_ix			numeric(18,0)								
//);		
//
//alter table min.df_area
//	add foreign key area_fldoff_fk (fldoff_ix)	
//		references min.df_fldoff (fldoff_ix)
//;
//
//alter table	min.df_trnty						
//add	
//(	
//	trnty_type			varchar(1)								
//);		
//

////4th april 2001
//
//alter table	min.tr_agrmnt						
//add	
//(	
//	ter_date				date				,
//	ter_type				varchar(1)			
//);		
//
//alter table	min.df_fd						
//add	
//(	
//	fa_post_dt				date				
//);		


////10th july 2001
//
//alter table	min.df_fd						
//add	
//(	
//	form_15h_req			varchar(1)		,			
//	form_15h_rcpt_dt		date				
//);		
//
//update	min.df_fd		
//set		form_15h_req = 'N'	
//;	
//
//commit ;	


////24th july 2001
//
//alter table	min.tr_suit_step	
//add	
//(	
//	compl_dt				date					,	
//	cancel_yn			varchar(3)				
//);		


////07th august 2001
//
//alter table	min.tr_insclm	
//add	
//(	
//	insclm_status			varchar(3)				
//);		
//
//alter table	min.tr_insu_detl	
//add	
//(	
//	insured_amt			numeric(12,2)				
//);		


////06th september 2001
//
//alter table	min.tr_insu_detl	
//add	
//(	
//	insu_dt				date				,				
//	policy_recvd		varchar(1)					
//);		
//
//alter table	min.tr_pdc_detl	
//add	
//(	
//	pdc_given_back		varchar(1)					
//);		
//
//alter table	min.tr_fa_detl				
//add	
//(	
//	instl_no				numeric(5,0)							
//);		


//////-------------------------------------------
//////-------------------------------------------
//////-------------------------------------------
////04th october 2001
//
//alter table	minsys.min_const		
//modify	const_value				varchar(2000)	
//;


////08th january 2002
//
//alter table	min.tr_amor_sch				
//add	
//(	
//	interval_mnth				numeric(5,0)							
//);		
//
//alter table	min.df_veh_ty				
//add	
//(	
//	veh_ty_group				varchar(200)	
//);		



////06th march 2002
//
//alter table	min.tr_tds_certi				
//add	
//(	
//	tds_per_itpa_no				varchar(50)							
//);		
//
//alter table	min.tr_tds_certi				
//modify	tds_circle				varchar(200)	
//;



// //-----------------------------------------------------------	
// //-----------------------------------------------------------	
// //
// // zmod_in_fd.sql	created from : 07th june 2002
// //
// //-----------------------------------------------------------	


//	//	Creation Of New Tables	// //


//drop table	min.tr_pmwd_detl			;
//
//create table min.tr_pmwd_detl				
//(	
//	pmwd_detl_ix			numeric(18,0)									,		
//	pmwd_ix					numeric(18,0)									,		
//	slno						numeric(5,0)									,		
//	st_int_dt				date												,
//	en_int_dt				date												,
//	nos_day_month			numeric(5,0)									,		
//	st_prn_amt				numeric(12,2)									,
//	int_amt					numeric(12,2)									,
//	tds_amt					numeric(12,2)									,
//	en_prn_amt				numeric(12,2)									,
//	notes						varchar(500)									,
//	primary key	(pmwd_detl_ix)												,
//	foreign key pmwd_master_fk (pmwd_ix)	references min.tr_pmwd (pmwd_ix)	
//);
//
//grant all on min.tr_pmwd_detl to min_user	;		


////Repayment/Renewal Details
//
//drop table	min.tr_repren			;
//
//create table min.tr_repren				
//(	
//	min_uid				varchar(50)		not null default current user	,
//	min_mid        	varchar(50)												,
//	min_stat       	varchar(50)												,
//	repren_ix			numeric(18,0)	not null								,		
//	co_ix					numeric(18,0)											,
//	docno					varchar(20)												,
//	docdt					date														,
//	doc_type				varchar(3)												,	
//	pb_ix					numeric(18,0)											,
//	fa_ix					numeric(18,0)											,
//	notes					varchar(500)											,	
//	primary key	(repren_ix)														,
//	foreign key repren_co_fk (co_ix)	references min.df_co (co_ix)	,	
//	foreign key repren_pb_fk (pb_ix)	references min.df_pb (pb_ix)	
//);
//
//grant all on min.tr_repren to min_user	;		
//
//
//drop table	min.tr_repren_detl			;
//
//create table min.tr_repren_detl				
//(	
//	repren_detl_ix			numeric(18,0)									,		
//	repren_ix				numeric(18,0)									,		
//	slno						numeric(5,0)									,		
//	rep_ren					varchar(1)										,
//	fd_ix						numeric(18,0)									,
//	old_fd_ix				numeric(18,0)									,
//	new_fd_ix				numeric(18,0)									,
//	ac_ix						numeric(18,0)									,
//	amt						numeric(12,2)									,
//	drcr						varchar(1)										,
//	cq_no						varchar(20)										,
//	narration				varchar(2000)									,
//	adj_id					numeric(18,0)									,
//	primary key	(repren_detl_ix)											,
//	foreign key repren_master_fk (repren_ix)	references min.tr_repren (repren_ix)	,	
//	foreign key repren_fd_fk (fd_ix)	references min.df_fd (fd_ix)	,	
//	foreign key repren_ac_fk (ac_ix)	references min.df_ac (ac_ix)		
//);
//
//grant all on min.tr_repren_detl to min_user	;		


////TDS On Brokerage
//
//drop table	min.tr_brktds			;
//
//create table min.tr_brktds				
//(	
//	min_uid				varchar(50)		not null default current user	,
//	min_mid        	varchar(50)												,
//	min_stat       	varchar(50)												,
//	brktds_ix			numeric(18,0)	not null								,
//	fd_brok_ix			numeric(18,0)											,
//	fd_ix					numeric(18,0)											,
//	brok_amt				numeric(12,2)											,	
//	tds_rt				numeric(12,2)											,
//	tds_amt				numeric(12,2)											,
//	post_fd_ix			numeric(18,0)											,
//	brok_dt				date														,	
//	notes					varchar(500)											,	
//	primary key	(brktds_ix)														,
//	foreign key brktds_fd_fk (fd_ix)	references min.df_fd (fd_ix)	
//);
//
//grant all on min.tr_brktds to min_user	;		
//

// //-----------------------------------------------------------	


//	//	Addition Of Columns In Existing Tables	// //


//alter table	min.df_cust_fd				
//add	
//(	
//	is_broker				varchar(3)				,
//	brok_rt_12m				numeric(12,2)			,	
//	brok_rt_24m				numeric(12,2)			,	
//	brok_rt_36m				numeric(12,2)			,	
//	brok_rt_48m				numeric(12,2)			,	
//	brok_rt_60m				numeric(12,2)				
//);		

//alter table	min.df_fd				
//add	
//(	
//	is_brk_paybl			varchar(3)				,
//	int_fr_dt				date						,
//	brok_rt					numeric(12,2)			,	
//	brok_amt					numeric(12,2)			,	
//	brk_ac_ix				numeric(18,0)			,
//	broker_ac_ix			numeric(18,0)			,
//	brk_tds_ac_ix			numeric(18,0)			,
//	tds_on_brk_amt			numeric(12,2)	
//);		

//alter table	min.df_tdsrt				
//add	
//(	
//	exempt_upto_amt_int		numeric(12,2)		,	
//	exempt_upto_amt_brk		numeric(12,2)				
//);		
//
//alter table	min.df_fd				
//add	
//(	
//	tds_on_int_basis		varchar(3)				,	
//	form_15h_recvd			varchar(1)					
//);		
//
//alter table	min.tr_pabl				
//add	
//(	
//	tds_on_int_basis		varchar(3)				,	
//	form_15h_recvd			varchar(1)				,	
//	form_15h_rcpt_dt		date						
//);		
//
//alter table	min.tr_deis				
//add	
//(	
//	tds_on_int_basis		varchar(3)				,	
//	form_15h_recvd			varchar(1)				,				
//	form_15h_rcpt_dt		date						
//);		
//
//
//alter table	min.df_cust_fd				
//add	
//(	
//	tds_on_brk_basis		varchar(3)					
//);		


//alter table	min.df_fd				
//add	
//(	
//	tds_on_brk_rt		numeric(12,2)					
//);		
//
//
//alter table	min.df_cust_fd				
//add	
//(	
//	tds_on_brk_rt		numeric(12,2)					
//);		
//
 
// //-----------------------------------------------------------	


//	//	Updation In Existing Tables	// //


//update	min.df_cust_fd	
//set		is_broker = 'N'	,
//			brok_rt_12m = 0.00,	
//			brok_rt_24m = 0.00,	
//			brok_rt_36m = 0.00,	
//			brok_rt_48m = 0.00,	
//			brok_rt_60m = 0.00	
//;	
//
//commit	;


//update	min.df_fd				
//set		is_brk_paybl = 'N'	,	
//			int_fr_dt = fd_docdt	,	
//			brok_rt = 0.00			,	
//			brok_amt = 0.00		,
//			tds_on_brk_amt = 0.00	
//;		
//
//commit	;	
//
//
//update	min.df_tdsrt	
//set		exempt_upto_amt_int = 0.00	,	
//			exempt_upto_amt_brk = 0.00	
//;	
//
//commit	;	
//
//
//update	min.df_fd				
//set		tds_on_int_basis = '1' ,	
//			form_15h_recvd = 'N'	
//;		
//
//commit	;	
//
//
//update	min.df_cust_fd	
//set		tds_on_brk_basis = '1'	
//;		
//
//commit	;	


//update	min.df_fd				
//set		tds_on_brk_rt = 0		
//;		
//
//commit	;	
//
//
//update	min.df_cust_fd	
//set		tds_on_brk_rt = 0	
//;		
//
//commit	;	
//

// //-----------------------------------------------------------	
// //-----------------------------------------------------------	



////02nd sep 2002
//
//alter table	min.df_fd					
//add	
//(	
//	brktds_ix				numeric(18,0)							
//);		


////19th sep 2002
//
//alter table	min.tr_amor_sch_detl					
//add	
//(	
//	inex_ty				varchar(1)							
//);		


////09th jan 2003
//
//alter table	min.tr_agrmnt					
//add	
//(	
//	irr_dr_ac_ix				numeric(18,0)				,					
//	irr_cr_ac_ix				numeric(18,0)							
//);		


////14th may 2003
//
//alter table	min.tr_tds_certi				
//add	
//(	
//	fa_detl_ix					numeric(18,0)							
//);		



//21st june 2003

alter table min.tr_tds_certi
	add foreign key tds_deis_ix (deis_ix)	
		references min.tr_deis (deis_ix)
;


alter table min.tr_tds_certi
	add foreign key tds_pabl_ix (pabl_ix)	
		references min.tr_pabl (pabl_ix)
;


alter table min.tr_tds_certi
	add foreign key tds_fa_ix (fa_ix)	
		references min.tr_fa (fa_ix)
;


alter table min.tr_tds_certi
	add foreign key tds_fa_detl_ix (fa_detl_ix)	
		references min.tr_fa_detl (fa_detl_ix)
;


