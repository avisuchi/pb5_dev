//alter table min.ti_py_pay add("food_stuff_rate" numeric(12,2)  ,
//				"food_stuff_amt"	numeric(12,2),
//				"khurcha_amt"	numeric(12,2));
//
//alter table min.df_py_emp add("food_stuff_rate" numeric(12,2)  ,
//				"food_stuff_bassis" varchar(15)) ;
//
//alter table min.tr_py_att add ("khurcha_amt"	numeric(12,2));
//
//update min.df_py_emp set "food_stuff_rate" =2.72 ,
//									"food_stuff_bassis" = 'D';

//alter table min.ti_py_paysum add ("khurcha_amt"			numeric(12,2));
//
//alter table min.df_py_emp add("ptax_othrs_amt" numeric(12,2));

update min.df_py_emp set cost_ix = 519000002918 where emp_type ='G';
