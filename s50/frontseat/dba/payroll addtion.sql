



alter table	min.df_py_codept add						
(	comp_6_title				varchar(30)												,
	comp_7_title				varchar(30)												,
	comp_8_title				varchar(30)												,
	comp_9_title				varchar(30)										
);

grant all on min.df_py_codept	to min_user		;	

alter table	min.df_py_emp	add					
(	
	
   comp_6_rate					numeric(12,2) 											,
	comp_7_rate					numeric(12,2) 											,
	comp_8_rate					numeric(12,2) 											,
	comp_9_rate					numeric(12,2) 											,
	emp_dept_ix					numeric(18,0) 											,
	dt_of_traing 				date 														,
	ext_of_traing 				date 														,
	dt_of_probation 			date 														,
	ext_of_probation 			date 														,
	dt_of_confermation		date 														,
	blood_group					varchar(10)												,
	emp_type						varchar(3)										
);

grant all on min.df_py_emp	to min_user		;	



alter table min.tr_py_adv	add(deduct_from date,
										 suspend_deduct varchar(10));

grant all on min.tr_py_adv	to min_user		;	


alter table min.ti_py_pay add(
	comp_6_ba					numeric(12,2) 											,
	comp_6_rate					numeric(12,2)											,
	comp_6_amt					numeric(12,2) 											,
	comp_7_ba					numeric(12,2) 											,
	comp_7_rate 				numeric(12,2) 											,
	comp_7_amt					numeric(12,2) 											,
	comp_8_ba					numeric(12,2) 											,
	comp_8_rate					numeric(12,2) 											,
	comp_8_amt 					numeric(12,2) 											,
	comp_9_ba					numeric(12,2) 											,
	comp_9_rate					numeric(12,2) 											,
	comp_9_amt 					numeric(12,2)											);
grant all on min.ti_py_pay	to min_user		;	

alter table	min.ti_py_paysum	add					
(	
	comp_6_amt					numeric(12,2)											,
	comp_7_amt					numeric(12,2) 											,
	comp_8_amt 					numeric(12,2) 											,
	comp_9_amt 					numeric(12,2) 											
	
);

grant all on min.ti_py_paysum	to min_user		;	


