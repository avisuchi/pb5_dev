create table min.df_acsl_gr
(
 	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	acsl_gr_ix			numeric(18,0)	not null								,
	acsl_gr_cd			varchar(15)												,
	acsl_gr_title		varchar(50)		not null								,
	acsl_gr_type		char(10)                      					,
	print_pos			numeric(8,4)											,
	ac_categ_ix			numeric(18,0)  										,
	notes					varchar(500)                  					,
	primary key (acsl_gr_ix)
);

grant all on min.df_acsl_gr to min_user ;

create unique index acsl_gr_cd 
	on min.df_acsl_gr (acsl_gr_cd asc)	;

create unique index acsl_gr_title 
	on min.df_acsl_gr (acsl_gr_title asc)	;

alter table min.df_ac add(acsl_gr_ix numeric(18,0),
foreign key acsl_gr (acsl_gr_ix)	references min.df_acsl_gr (acsl_gr_ix));