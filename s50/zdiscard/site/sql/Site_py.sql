drop table	min.tr_py_pmnt	;

create table	min.tr_py_pmnt					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	pmnt_ix				numeric(18,0)	not null								,
	emp_ix				numeric(18,0)											,
	codept_ix			numeric(18,0)											,
	pmnt_ac_ix			numeric(18,0)											,
	dr_ac_ix				numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	cheque_no			varchar(20)												,
	ch_date				date														,
	amount				numeric(12,2)											,
	is_bank_br			varchar(50)												,
	narration			varchar(500)											,
	primary key (pmnt_ix)			
);

grant all on min.tr_py_pmnt to min_user		;	


alter table	 min.tr_py_pmnt
	add foreign key pmnt_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.tr_py_pmnt
	add foreign key pmnt_codept_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;

////////


drop table	min.tr_py_recv	;

create table	min.tr_py_recv					
(	
	min_uid				varchar(50)		not null	default current user	,
	min_mid				varchar(50)												,
	min_stat				varchar(50)												,
	recv_ix				numeric(18,0)	not null								,
	emp_ix				numeric(18,0)											,
	codept_ix			numeric(18,0)											,
	recv_ac_ix			numeric(18,0)											,
	cr_ac_ix				numeric(18,0)											,
	fa_ix					numeric(18,0)											,
	pb_ix					numeric(18,0)											,
	docno					varchar(20)												,
	docdt					date														,
	cheque_no			varchar(20)												,
	ch_date				date														,
	amount				numeric(12,2)											,
	is_bank_br			varchar(50)												,
	narration			varchar(500)											,
	primary key (recv_ix)			
);

grant all on min.tr_py_recv to min_user		;	


alter table	 min.tr_py_recv
	add foreign key recv_emp_fk (emp_ix)	
		references min.df_py_emp (emp_ix)			
			on delete restrict	;

alter table	 min.tr_py_recv
	add foreign key recv_codept_fk (codept_ix)	
		references min.df_py_codept (codept_ix)			
			on delete restrict	;

