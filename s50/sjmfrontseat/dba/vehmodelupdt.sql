update min.tr_gnb_v_vhbl v, min.tr_gnb_v_vhbl_detl vd,min.df_gnb_chas c
set v.model_ix = c.model_ix
where v.vhbl_ix = vd.vhbl_ix
and vd.chas_ix = c.chas_ix
and vd.slno = 1
and v.model_ix is null ;

commit 
;