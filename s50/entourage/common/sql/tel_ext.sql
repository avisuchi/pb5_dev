drop table min.df_tel_ext ;

create table min.df_tel_ext
( 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
  	tel_ext_ix 		numeric(18,0),
  	dept_cd 			varchar(20) ,
  	dept_title 		varchar(50) not null,
  	ext_numbers 	varchar(250),
  	notes				varchar(250),
	primary key (tel_ext_ix),
)
;
create unique index df_tel_ext_i1 on min.df_tel_ext(dept_title)
;