alter table min.df_elec_mtr add (trans_loss_rate numeric (12,2), 
                                  int_rate numeric (12,2));

alter table min.ti_elec_gen_detl add (trans_loss_rate numeric (12,2), 
                                  int_rate numeric (12,2));

alter table min.ti_elec_gen add (tot_meter_rent numeric (12,2));
