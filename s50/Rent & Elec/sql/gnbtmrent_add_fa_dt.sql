alter table min.ti_elec_gen add(elec_fa_dt date);
alter table min.ti_rent_gen add(rent_fa_dt date);

update min.ti_elec_gen
set elec_fa_dt = elec_bill_dt ;

update min.ti_rent_gen
set rent_fa_dt = rent_bill_dt ;

commit ;