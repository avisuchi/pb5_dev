update min.tr_itrn i, min.tr_chal c
set i.itrn_no = c.chal_no
where c.chal_ix = i.chal_ix ;

commit ;