//drop table min.df_input;
//drop table min.df_input_hdr;
create table min.df_input_hdr
(min_uid			varchar(50) NOT NULL DEFAULT current user,              
 min_mid			varchar(50),
 min_stat 		varchar(50),
 input_hdr_ix	bigint,
 fin_base_ix	bigint,//redundant
 fin_color_ix	bigint,
 fin_size_ix_1	bigint,
 fin_size_ix_2	bigint,
 fin_size_ix_3	bigint,
 fin_size_ix_4	bigint,
 fin_size_ix_5	bigint,
 fin_size_ix_6	bigint,
 fin_size_ix_7	bigint,
 fin_size_ix_8	bigint,
 fin_size_ix_9	bigint,
 fin_size_ix_10	bigint,
 fin_size_ix_11	bigint,
 fin_size_ix_12	bigint,
 fin_size_ix_13	bigint,
 fin_size_ix_14	bigint,
 fin_size_ix_15	bigint,
 primary key (input_hdr_ix),
 foreign key (fin_color_ix) references min.df_color(color_ix),
 foreign key (fin_size_ix_1) references min.df_size(size_ix),
 foreign key (fin_size_ix_2) references min.df_size(size_ix),
 foreign key (fin_size_ix_3) references min.df_size(size_ix),
 foreign key (fin_size_ix_4) references min.df_size(size_ix),
 foreign key (fin_size_ix_5) references min.df_size(size_ix),
 foreign key (fin_size_ix_6) references min.df_size(size_ix),
 foreign key (fin_size_ix_7) references min.df_size(size_ix),
 foreign key (fin_size_ix_8) references min.df_size(size_ix),
 foreign key (fin_size_ix_9) references min.df_size(size_ix),
 foreign key (fin_size_ix_10) references min.df_size(size_ix),
 foreign key (fin_size_ix_11) references min.df_size(size_ix),
 foreign key (fin_size_ix_12) references min.df_size(size_ix),
 foreign key (fin_size_ix_13) references min.df_size(size_ix),
 foreign key (fin_size_ix_14) references min.df_size(size_ix),
 foreign key (fin_size_ix_15) references min.df_size(size_ix)
)
;
create unique index df_input_hdr_I1 on min.df_input_hdr(fin_base_ix, fin_color_ix)
;
grant all on min.df_input_hdr to min_user
;
	

// Production Inputs (Child) : Materials Required

create table min.df_input
(input_hdr_ix	bigint not null,
 slno				numeric(5,0) ,
 input_ix 		bigint,
 fin_base_ix	bigint, //redundant
 fin_color_ix	bigint,
 proc_ix			bigint,
 raw_base_ix	bigint, //redundant
 raw_color_ix	bigint,
 raw_size_ix_1	bigint,
 raw_qnty_1		numeric(8,4) ,
 raw_size_ix_2	bigint,
 raw_qnty_2		numeric(8,4) ,
 raw_size_ix_3	bigint,
 raw_qnty_3		numeric(8,4) ,
 raw_size_ix_4	bigint,
 raw_qnty_4		numeric(8,4) ,
 raw_size_ix_5	bigint,
 raw_qnty_5		numeric(8,4) ,
 raw_size_ix_6	bigint,
 raw_qnty_6		numeric(8,4) ,
 raw_size_ix_7	bigint,
 raw_qnty_7		numeric(8,4) ,
 raw_size_ix_8	bigint,
 raw_qnty_8		numeric(8,4) ,
 raw_size_ix_9	bigint,
 raw_qnty_9		numeric(8,4) ,
 raw_size_ix_10	bigint,
 raw_qnty_10		numeric(8,4) ,
 raw_size_ix_11	bigint,
 raw_qnty_11		numeric(8,4) ,
 raw_size_ix_12	bigint,
 raw_qnty_12		numeric(8,4) ,
 raw_size_ix_13	bigint,
 raw_qnty_13		numeric(8,4) ,
 raw_size_ix_14	bigint,
 raw_qnty_14		numeric(8,4) ,
 raw_size_ix_15	bigint,
 raw_qnty_15		numeric(8,4) ,
 remarks 			varchar(100) ,	
 primary key (input_ix),
 foreign key (input_hdr_ix) references min.df_input_hdr(input_hdr_ix),
 foreign key (proc_ix) references min.df_proc(proc_ix),
 foreign key (raw_color_ix) references min.df_color(color_ix),
 foreign key (raw_size_ix_1) references min.df_size(size_ix),
 foreign key (raw_size_ix_2) references min.df_size(size_ix),
 foreign key (raw_size_ix_3) references min.df_size(size_ix),
 foreign key (raw_size_ix_4) references min.df_size(size_ix),
 foreign key (raw_size_ix_5) references min.df_size(size_ix),
 foreign key (raw_size_ix_6) references min.df_size(size_ix),
 foreign key (raw_size_ix_7) references min.df_size(size_ix),
 foreign key (raw_size_ix_8) references min.df_size(size_ix),
 foreign key (raw_size_ix_9) references min.df_size(size_ix),
 foreign key (raw_size_ix_10) references min.df_size(size_ix),
 foreign key (raw_size_ix_11) references min.df_size(size_ix),
 foreign key (raw_size_ix_12) references min.df_size(size_ix),
 foreign key (raw_size_ix_13) references min.df_size(size_ix),
 foreign key (raw_size_ix_14) references min.df_size(size_ix),
 foreign key (raw_size_ix_15) references min.df_size(size_ix)
)
;
grant all on min.df_input to min_user
;


create unique index df_mproc_i1 on min.df_mproc( mproc_type );





