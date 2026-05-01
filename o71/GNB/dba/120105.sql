alter table  min.tr_gnb_v_vhbl add(salsmn_ix numeric(18,0)
											  constraint df_gnb_salsmn_f10 
											  references df_gnb_salsmn( salsmn_ix ),
											  br_co_ix numeric(18,0)
											  constraint df_gnb_br_co_f11 
											  references df_co( co_ix )
												);			

alter table min.df_gnb_rjob add(model_ix numeric(18,0)
										  constraint df_gnb_rjob_f6 
										  references df_gnb_model( model_ix ));
