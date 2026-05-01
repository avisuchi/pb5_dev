update min.tr_gnb_sppu_spr
set notes = null
;
commit
;
alter table min.tr_gnb_sppu_spr modify notes numeric(10,2) ;

update min.tr_gnb_sppu_spr
set notes = 0
;
commit
;
alter table min.tr_gnb_spch add( stax_ix  number(18,0) constraint tr_gnb_spch_F6
                                references min.df_gnb_stax( stax_ix ));
