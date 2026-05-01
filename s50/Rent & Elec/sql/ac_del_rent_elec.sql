
delete from min.df_ac
where ac_ix in(
select a.ac_ix  from min.df_ac a left outer join min.df_fa_post p on a.ac_ix = p.ac_ix 
											left outer join min.tr_fa_detl d on a.ac_ix = d.ac_ix 
											left outer join min.df_co_rent_elec e on a.ac_ix = e.elec_ac_ix
											left outer join min.df_co_rent_elec e1 on a.ac_ix = e1.rent_comp_1_ac_ix
											left outer join min.df_co_rent_elec e2 on a.ac_ix = e2.rent_comp_2_ac_ix
											left outer join min.df_co_rent_elec e3 on a.ac_ix = e3.rent_comp_3_ac_ix
											left outer join min.df_co_rent_elec e4 on a.ac_ix = e4.rent_comp_4_ac_ix
											left outer join min.df_co_rent_elec e5 on a.ac_ix = e5.rent_comp_5_ac_ix
											left outer join min.ti_rent_gen r on a.ac_ix = r.occu_rent_ac_ix
											left outer join min.ti_elec_gen el on a.ac_ix = el.occu_elec_ac_ix



where p.ac_ix is null
and d.ac_ix is null
and e.elec_ac_ix is null
and e1.rent_comp_1_ac_ix is null
and e2.rent_comp_2_ac_ix is null
and e3.rent_comp_3_ac_ix is null
and e4.rent_comp_4_ac_ix is null
and e5.rent_comp_5_ac_ix is null
and r.occu_rent_ac_ix is null
and el.occu_elec_ac_ix is null
)

;
commit ;

