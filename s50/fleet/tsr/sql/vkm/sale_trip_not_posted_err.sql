select distinct s.tran_type,s.docno,s.docdt ,a.ac_title
from min.tr_sale_detl sd,min.tr_sale s,min.df_ac a
where s.sale_ix = sd.sale_ix
and s.ac_ix = a.ac_ix
and s.tran_type = 'S'
and not exists(select item_sale_detl_ix from min.tr_cons where item_sale_detl_ix = sd.sale_detl_ix)
union all
select distinct s.tran_type,s.docno,s.docdt ,a.ac_title
from min.tr_sale_detl sd,min.tr_sale s,min.df_ac a
where s.sale_ix = sd.sale_ix
and s.ac_ix = a.ac_ix
and s.tran_type = 'G'
and not exists(select goods_item_sale_detl_ix from min.tr_cons where goods_item_sale_detl_ix = sd.sale_detl_ix)
select distinct s.tran_type,s.docno,s.docdt ,a.ac_title
from min.tr_sale_detl sd,min.tr_sale s,min.df_ac a
where s.sale_ix = sd.sale_ix
and s.ac_ix = a.ac_ix
and s.tran_type = 'O'
and not exists(select out_veh_sale_ix from min.tr_cons where out_veh_sale_ix = sd.sale_detl_ix)
select distinct s.tran_type,s.docno,s.docdt ,a.ac_title
from min.tr_sale_detl sd,min.tr_sale s,min.df_ac a
where s.sale_ix = sd.sale_ix
and s.ac_ix = a.ac_ix
and s.tran_type = 'P'
and not exists(select supp_sale_ix from min.tr_cons where supp_sale_ix = sd.sale_detl_ix)


								
;	
