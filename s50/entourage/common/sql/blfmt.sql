drop table min.df_blfmt
;
create table min.df_blfmt
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	blfmt_ix			numeric(18,0),
	blfmt_cd			varchar(20),
	blfmt_title		varchar(50),
	band_hdr			numeric(14,0),
	band_ftr			numeric(14,0),
	pre_prn			varchar(2),
	fld_1				varchar(100),
	fld_2				varchar(100),
	fld_3				varchar(100),
	fld_4				varchar(100),
	primary key (blfmt_ix)
);

grant  all on min.df_blfmt to min_user
;

drop table min.df_blfmt_detl
;
create table min.df_blfmt_detl
(	blfmt_ix			numeric(18,0),
	blfmt_detl_ix	numeric(18,0),
	slno				numeric(2,0),
	prn_text			varchar(500),
	prn_type			varchar(20),
	font_type		varchar(2),
	text_align		varchar(2),
	line_no			integer,
	band_pos			varchar(2),
	fld_1				varchar(100),
	fld_2				varchar(100),
	fld_3				varchar(100),
	fld_4				varchar(100),
	primary key (	blfmt_detl_ix	),
	foreign key ( blfmt_ix ) references min.df_blfmt ( blfmt_ix)
);

grant  all on min.df_blfmt_detl to min_user
;

alter table min.df_pos
add blfmt_ix		numeric(18,0);

alter table min.df_pos
add foreign key fk_blfmt_ix (blfmt_ix) references min.df_blfmt
;