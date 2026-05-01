//drop table min.tr_itrn_color
//;
//drop table min.tr_itrn
//;
//create table min.tr_itrn
//(
//	min_uid					varchar(50) default current user,
//	min_udt					datetime default current timestamp,
//	min_mid					varchar(50),
//	min_stat					varchar(50),
//	itrn_ix					bigint,
//	itrn_dt					date,
//	rec_iss					tinyint,
//	doc_no					varchar(15),
//	pty_ix					bigint,
//	base_ix					bigint,
//	lot_no					varchar(25),
//	batch_no					varchar(15),
//	proc_ix					bigint,
//	rate_1					numeric(8,2),	
//	rate_2					numeric(8,2),	
//	rate_3					numeric(8,2),	
//	rate_4					numeric(8,2),	
//	rate_5					numeric(8,2),	
//	rate_6					numeric(8,2),	
//	rate_7					numeric(8,2),	
//	rate_8					numeric(8,2),	
//	rate_9					numeric(8,2),
//	primary key	(itrn_ix),
//	foreign key (pty_ix) references min.df_pty(pty_ix),
//	foreign key (base_ix) references min.df_base(base_ix),
//	foreign key (proc_ix) references min.df_proc(proc_ix)
//)
//;
//
//create table min.tr_itrn_color
//(
//	itrn_color_ix			bigint,
//	itrn_ix					bigint,
//	slno						tinyint,
//	qnty_1					numeric(10,3),
//	qnty_2					numeric(10,3),
//	qnty_3					numeric(10,3),
//	qnty_4					numeric(10,3),
//	qnty_5					numeric(10,3),
//	qnty_6					numeric(10,3),
//	qnty_7					numeric(10,3),
//	qnty_8					numeric(10,3),
//	qnty_9					numeric(10,3),
//	primary key	(itrn_color_ix),
//	foreign key (itrn_ix) references min.tr_itrn(itrn_ix)
//)
//;

//alter table min.df_proc add
//(	proc_rate 				numeric(8,2)
//)
//;

//alter table min.df_base add
//(	size_1					varchar(15),
//	size_2					varchar(15),
//	size_3					varchar(15),
//	size_4					varchar(15),
//	size_5					varchar(15),
//	size_6					varchar(15),
//	size_7					varchar(15),
//	size_8					varchar(15),
//	size_9					varchar(15)
//);
////repeat 
//update min.df_base, min.df_size
//	set df_base.size_4= df_size.size_cd
//	where df_base.base_ix = df_size.base_ix
//	 and	df_size.slno = 4;
//commit ;

alter table min.df_base add
( min_udt		datetime default current timestamp)
;

