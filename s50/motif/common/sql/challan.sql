//	Challan entry

//drop table min.tr_chal_sale;
//drop table min.tr_chal_prod;
//drop table min.tr_itrn_detl;
//drop table min.tr_itrn;
//drop table min.tr_chal;

CREATE TABLE  min.tr_chal
	(	min_uid 				varchar(50)     NOT NULL DEFAULT current user,
		min_mid 				varchar(50)   	,
		min_stat 			varchar(50)  	,	
		chal_ix				bigint	,
		acyear_ix			numeric(18,0),
		co_ix					numeric(18,0),
		chal_no				varchar(15),
		chal_dt				date,
		item_type  			char(1),
		rec_iss    			char(1),
		doc_type   			char(1),
		po_ix					bigint,
		ord_ix				bigint,

		from_base_ix		bigint			,
		from_batch_ix		bigint			,
		from_mproc_ix		bigint,
		from_pty_ix			bigint,
		from_status			char(1),
		from_ref_id			bigint,
		from_ref_completed		char(1),
		use_conversion		char(1),

		to_base_ix			bigint			,
		to_batch_ix			bigint			,
		to_mproc_ix			bigint,
		to_pty_ix			bigint,
		to_status			char(1),
		to_ref_id			bigint,

		defect_pty_ix		bigint,
		defect_dt			date,
		defect_remarks		varchar(200),

		rtlist_ix			bigint,

		primary key (chal_ix) ,

foreign key (co_ix) references min.df_co(co_ix),
foreign key (acyear_ix) references min.df_acyear(acyear_ix),
foreign key (po_ix) references min.tr_po(po_ix),
foreign key (ord_ix) references min.tr_ord(ord_ix),

foreign key (from_base_ix) references min.df_base(base_ix) ,
foreign key (from_batch_ix) references min.tr_batch(batch_ix) ,
foreign key (from_mproc_ix) references min.df_mproc(mproc_ix),
foreign key (from_pty_ix) references min.df_pty(pty_ix),

foreign key (to_base_ix) references min.df_base(base_ix) ,
foreign key (to_batch_ix) references min.tr_batch(batch_ix) ,
foreign key (to_mproc_ix) references min.df_mproc(mproc_ix),
foreign key (to_pty_ix) references min.df_pty(pty_ix),

foreign key (defect_pty_ix) references min.df_pty(pty_ix),
foreign key (rtlist_ix) references min.df_rtlist(rtlist_ix)

)	
grant all on min.tr_chal to min_user;

create table  min.tr_itrn
(			min_uid 				varchar(50)     NOT NULL DEFAULT current user,
			min_mid 				varchar(50)   	,
			min_stat 			varchar(50)  	,
			acyear_ix			numeric(18,0)	,
			co_ix					numeric(18,0)	,
			row_type				char(1)			,
			rec_iss				char(1)			,	
			chal_ix				bigint			,
			itrn_ix				bigint			,
			itrn_no				varchar(15)		,
			itrn_dt				date				,
			mproc_ix				bigint			,
			pty_ix				bigint			,
			status				char(1)			,
			ref_itrn_ix			bigint			,
			base_ix				bigint			,
			batch_ix				bigint			, 
			ref_id 				bigint			,
			ref_completed		char(1)			,
	primary key (itrn_ix) ,
	foreign key (chal_ix) references min.tr_chal(chal_ix),
	foreign key (batch_ix) references min.tr_batch(batch_ix),
	foreign key (base_ix) references min.df_base(base_ix),
	foreign key (mproc_ix) references min.df_mproc(mproc_ix),
	foreign key (pty_ix) references min.df_pty(pty_ix),
	foreign key (co_ix) references min.df_co(co_ix),
	foreign key (acyear_ix) references min.df_acyear(acyear_ix));

grant all on min.tr_itrn to min_user;

create index tr_itrn_i1_ref_id on min.tr_itrn( ref_id );	
	
 
create table min.tr_itrn_detl
(		chal_ix			bigint,
		itrn_ix 			bigint,
		itrn_detl_ix	bigint,
		row_type 		char(1),	  //= R/I 
		slno				numeric(5,0),
		rec_iss	 		char(1),   //1/5/...
		status			char(1),	//(rej/alt/normal)
		base_ix				bigint,			
		color_ix				bigint,			
		fg_color_ix			bigint,
		batch_ix				bigint,
		batch_detl_ix		bigint,			
		ref_itrn_detl_ix	bigint,
		case_no				varchar(50),
		lot_no				varchar(50),
		qnty_1					numeric(10,3),
		qnty_2					numeric(10,3),
		qnty_3					numeric(10,3),
		qnty_4					numeric(10,3),
		qnty_5					numeric(10,3),
		qnty_6					numeric(10,3),
		qnty_7					numeric(10,3),
		qnty_8					numeric(10,3),
		qnty_9					numeric(10,3),
		qnty_10					numeric(10,3),
		qnty_11					numeric(10,3),
		qnty_12					numeric(10,3),
		qnty_13					numeric(10,3),
		qnty_14					numeric(10,3),
		qnty_15					numeric(10,3),
		tot_qnty					numeric(10,3),
		tot_amt					numeric(12,2),
		rate_1					numeric(10,2),
		rate_2					numeric(10,2),
		rate_3					numeric(10,2),
		rate_4					numeric(10,2),
		rate_5					numeric(10,2),
		rate_6					numeric(10,2),
		rate_7					numeric(10,2),
		rate_8					numeric(10,2),
		rate_9					numeric(10,2),
		rate_10					numeric(10,2),
		rate_11					numeric(10,2),
		rate_12					numeric(10,2),
		rate_13					numeric(10,2),
		rate_14					numeric(10,2),
		rate_15					numeric(10,2),
		max_size					numeric(5,0),
		prog_rt_1					numeric(10,2),
		prog_rt_2					numeric(10,2),
		prog_rt_3					numeric(10,2),
		prog_rt_4					numeric(10,2),
		prog_rt_5					numeric(10,2),
		prog_rt_6					numeric(10,2),
		prog_rt_7					numeric(10,2),
		prog_rt_8					numeric(10,2),
		prog_rt_9					numeric(10,2),
		prog_rt_10					numeric(10,2),
		prog_rt_11					numeric(10,2),
		prog_rt_12					numeric(10,2),
		prog_rt_13					numeric(10,2),
		prog_rt_14					numeric(10,2),
		prog_rt_15					numeric(10,2),
		pty_chgbl					char(1)  	 ,// this may have to be set to null in Internal rows sometimes
		primary key (itrn_detl_ix) ,
	foreign key (chal_ix) references min.tr_chal(chal_ix),
	foreign key (base_ix) references min.df_base(base_ix),
	foreign key (color_ix) references min.df_color(color_ix),
	foreign key (itrn_ix) references min.tr_itrn(itrn_ix),
	foreign key (fg_color_ix) references min.df_color(color_ix)
);

grant all on min.tr_itrn_detl to min_user;
		
//Finish	product against raw mateial

create table  min.tr_chal_prod
(	chal_ix					bigint,
	chal_prod_ix			bigint,
	batch_detl_ix			bigint not null,
	slno						numeric(5,0),
	qnty_1					numeric(10,3),
	qnty_2					numeric(10,3),
	qnty_3					numeric(10,3),
	qnty_4					numeric(10,3),
	qnty_5					numeric(10,3),
	qnty_6					numeric(10,3),
	qnty_7					numeric(10,3),
	qnty_8					numeric(10,3),
	qnty_9					numeric(10,3),
	qnty_10					numeric(10,3),
	qnty_11					numeric(10,3),
	qnty_12					numeric(10,3),
	qnty_13					numeric(10,3),
	qnty_14					numeric(10,3),
	qnty_15					numeric(10,3),
	tot_qnty					numeric(10,3),
	max_size					numeric(5,0),		
	primary key (chal_prod_ix) ,
	foreign key (batch_detl_ix) references min.tr_batch_detl(batch_detl_ix),
	foreign key (chal_ix) references min.tr_chal(chal_ix));

grant all on min.tr_chal_prod to min_user;


create table  min.tr_chal_sale
(	chal_ix				bigint,
	chal_sale_ix		bigint,
	case_no				varchar(200),
	fr_case numeric (10,0),
	to_case numeric (10,0),		
	primary key (chal_sale_ix) ,
	foreign key (chal_ix) references min.tr_chal(chal_ix));

grant all on min.tr_chal_prod to min_user;
