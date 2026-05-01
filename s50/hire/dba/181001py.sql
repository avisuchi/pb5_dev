// To avoid hanging rows in advadj where pc_ix is not in pay table

alter table min.ti_py_advadj modify pc_ix null;
update min.ti_py_advadj
set pc_ix = null
where pc_ix = 0 ;
commit ;

alter table	 min.ti_py_advadj
	add foreign key pc_ix_fk (pc_ix)	
		references min.ti_py_pay (pc_ix)			
			on delete restrict	;
