update min.ti_rent_gen , min.df_unit a
set min.ti_rent_gen.occu_rent_ac_ix =  a.occu_rent_ac_ix 
                
where a.unit_ix = min.ti_rent_gen.unit_ix ;

update min.df_ac
set ac_title = trim(ac_title);

