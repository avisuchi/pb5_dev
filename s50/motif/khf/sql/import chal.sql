drop TABLE  min.tr_chal_tmp ;
CREATE TABLE  min.tr_chal_tmp
	(	tmp_ix				numeric(10,0)default	autoincrement,
		chal_no				varchar(15),
		chal_dt				date,
		to_pty_ix			bigint,
		fr_case				numeric (12,0),
		to_case				numeric (12,0),
		fr_pty_ix			bigint,
		ord_ix				bigint,
		primary key (tmp_ix),
		foreign key (to_pty_ix) references min.df_pty(pty_ix),
		foreign key (fr_pty_ix) references min.df_pty(pty_ix),
		foreign key (ord_ix) references min.tr_ord(ord_ix)	);
		
create unique index "u1"
   on min.tr_chal_tmp
	(chal_no,chal_dt) ;


drop TABLE  min.tr_chal_detl_tmp ;
CREATE TABLE  min.tr_chal_detl_tmp
	(	tmp_detl_ix			numeric(10,0)default	autoincrement,
		tmp_ix				numeric(10,0),
		chal_no				varchar(15),
		chal_dt				date,
		base_ix			   bigint,
		size					varchar(20),
		qty					numeric (12,2),
		primary key (tmp_detl_ix),
		foreign key (base_ix) references min.df_base(base_ix),
		foreign key (tmp_ix) references min.tr_chal_tmp(tmp_ix));
		
create unique index "u1"
   on min.tr_chal_detl_tmp
	(tmp_ix,base_ix,size,qty) ;
