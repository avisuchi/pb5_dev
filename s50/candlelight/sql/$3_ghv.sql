update	min.tr_bill bh, 
			min.tr_bill_detl bd,
			min.df_inv_item it 
set		bd.disc_amt = bd.item_amt * ( bh.bill_disc_rate / 100 )
where		bd.item_ix = it.item_ix
and		it.disc_yn = 'Y' 
;