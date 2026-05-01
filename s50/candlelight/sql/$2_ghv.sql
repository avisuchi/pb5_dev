//select	bh.bill_no,
//			bh.bill_date,
//			bh.bill_gross_amt,
//			bh.bill_disc_amt,
//			bh.bill_stax_amt,
//			bh.bill_surch_amt,
//			bh.bill_ltax_amt,
//			bh.bill_amount,
//			'H'
//from		min.tr_bill bh
//where		bh.bill_date = date('1999-05-14')
//union all
//select	max(bh.bill_no),
//			max(bh.bill_date),
//			sum(bd.item_amt),
//			sum(bd.disc_amt),
//			sum(bd.stax_amt),
//			sum(bd.surch_amt),
//			sum(bd.ltax_amt),
//			round(sum(bd.item_net_amt),0),
//			'D'
//from		min.tr_bill bh,
//			min.tr_bill_detl bd
//where		bh.bill_ix = bd.bill_ix
//and		bh.bill_date = date('1999-05-14')
//group by bd.bill_ix
//order by 1
//;

//select	sum(bh.bill_gross_amt),
//			sum(bh.bill_disc_amt),
//			sum(bh.bill_stax_amt),
//			sum(bh.bill_surch_amt),
//			sum(bh.bill_ltax_amt),
//			sum(bh.bill_amount),
//			'H'
//from		min.tr_bill bh
//where		bh.bill_date = date('1999-05-14')
//union all
//select	sum(bd.item_amt),
//			sum(bd.disc_amt),
//			sum(bd.stax_amt),
//			sum(bd.surch_amt),
//			sum(bd.ltax_amt),
//			round(sum(bd.item_net_amt),0),
//			'D'
//from		min.tr_bill bh,
//			min.tr_bill_detl bd
//where		bh.bill_ix = bd.bill_ix
//and		bh.bill_date = date('1999-05-14')
//;

//select	bh.bill_ix
//from		min.tr_bill bh
//where		bh.bill_no = '05355'
//;

select	*
from		min.tr_bill bh
where		bh.bill_ix = 511000345088
;

//select	*
//from		min.tr_bill_detl bd
//where		bd.bill_ix = 511000345088
//;

//select	*
//from 		min.tr_void_bill vbh
//where		vbh.bill_ix = 511000339206
//;

//select	*
//from 		min.tr_void_bill_detl vbd
//where		vbd.bill_ix = 511000339206
//;