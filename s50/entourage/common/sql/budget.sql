drop table min.df_budget
;
create table min.df_budget
(	min_uid 			varchar(50),
 	min_udt 			datetime,
  	min_mid 			varchar(50),
  	min_stat 		varchar(50),
	budget_ix		numeric(18,0),
	co_ix				numeric(18,0),
	budget_mnth		date,
	primary key ( budget_ix )
);

drop table min.df_budget_detl
;
create table min.df_budget_detl
(	budget_ix		numeric(18,0),
	budget_detl_ix	numeric(18,0),
	co_ix				numeric(18,0),
	budget_mnth		date,
	slno				numeric(5,0),
	ac_ix				numeric(18,0),
	amount			numeric(18,0),
	primary key	( budget_detl_ix ),
	foreign key (budget_ix) references min.df_budget(budget_ix),
	foreign key (ac_ix) references min.df_ac(ac_ix)
);
	