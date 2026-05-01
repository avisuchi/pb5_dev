// Adding foreign key constraints in table "df_gnb_modl_labr_rt"

alter table df_gnb_modl_labr_rt add
constraint modl_labr_rt_F1
foreign key (model_ix)
references df_gnb_model(model_ix);


alter table df_gnb_modl_labr_rt add
constraint modl_labr_rt_F2
foreign key (labr_ix)
references df_gnb_labr(labr_ix);