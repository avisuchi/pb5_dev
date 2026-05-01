update min.tr_inv_item,min.df_qlty set inv_excise_amt = inv_assessable_value * qlty_excise_rate / 100 
where min.tr_inv_item.qlty_ix = min.df_qlty.qlty_ix ;

update min.tr_inv_item,min.df_qlty set inv_cess_amt = inv_assessable_value * qlty_excise_cess_rate / 100 
where min.tr_inv_item.qlty_ix = min.df_qlty.qlty_ix ;