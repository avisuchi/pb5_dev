////Monthly
//
//select		month( bh.bill_date ) as mnth,
//				sum( bh.bill_amount ),
//				'H'
//from			min.tr_bill bh
//where			bh.bill_date >= date( '1999-02-01' )
//and			bh.bill_date <= date( '1999-06-30' )
//group by		mnth
//union all	
//select		month( bh.bill_date ) as mnth,
//				round( sum( bd.item_net_amt ), 0 ),
//				'D'
//from			min.tr_bill bh,
//				min.tr_bill_detl bd
//where			bh.bill_ix = bd.bill_ix
//and			bh.bill_date >= date( '1999-02-01' )
//and			bh.bill_date <= date( '1999-06-30' )
//group by		mnth
//order by		1
//;	


////Daily
//
//select		bh.bill_date,
//				sum( bh.bill_amount ),
//				'H'
//from			min.tr_bill bh
//where			bh.bill_date >= date( '1999-06-01' )
//and			bh.bill_date <= date( '1999-06-30' )
//group by		bh.bill_date
//union all	
//select		bh.bill_date,
//				round( sum( bd.item_net_amt ), 0 ),
//				'D'
//from			min.tr_bill bh,
//				min.tr_bill_detl bd
//where			bh.bill_ix = bd.bill_ix
//and			bh.bill_date >= date( '1999-06-01' )
//and			bh.bill_date <= date( '1999-06-30' )
//group by		bh.bill_date
//order by		1
//;


////Each Bill
//
//select 		bill_ix,
//				bill_date,
//				bill_no,
//				bill_gross_amt,
//				bill_disc_amt,
//				bill_stax_amt,
//				bill_surch_amt,
//				bill_ltax_amt,
//				bill_amount,
//				'H'  		
//from			min.tr_bill bh
//where			bh.bill_date >= date( '1999-04-09' )
//and			bh.bill_date <= date( '1999-04-09' )
//union all  
//select		bd.bill_ix,
//				max( bh.bill_date ),
//				max( bh.bill_no ),
//				sum( bd.item_amt ),
//				sum( bd.disc_amt ),
//				sum( bd.stax_amt ),
//				sum( bd.surch_amt ),
//				sum( bd.ltax_amt ),
//				round( sum( bd.item_net_amt ), 0 ),
//				'D' 
//from			min.tr_bill bh,
//				min.tr_bill_detl bd
//where			( bh.bill_ix = bd.bill_ix )
//and			bh.bill_date >= date( '1999-04-09' )
//and			bh.bill_date <= date( '1999-04-09' )
//group by		bd.bill_ix
//order by		2,1
//;


//select		bill_ix
//from 			min.tr_bill bh
//where			bh.bill_no = '06466'
//;

//select		*
//from			min.tr_bill_detl bd
//where			bd.bill_ix in ( 511000389386, 511000389378 )
//;

//
//select		*
//from			min.tr_void_bill vbh
//where			vbh.bill_ix in ( 511000389386, 511000389378 )
//;


//select		vbh.bill_ix,
//				vbh.bill_date,
//				vbh.bill_no,
//				vbh.bill_amount,
//				'H'
//from			min.tr_void_bill vbh
//where			vbh.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//union all
//select		vbd.bill_ix,
//				max( vbh.bill_date ),
//				max( vbh.bill_no ),
//				sum( vbd.item_net_amt ),
//				'D'
//from			min.tr_void_bill vbh,
//				min.tr_void_bill_detl vbd
//where			vbh.bill_ix = vbd.bill_ix
//and			vbh.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//group by 	vbd.bill_ix
//order by 	1
//;


//select 		*
//from			min.tr_unbilled_kot ukh
//where			ukh.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//;


//select 		*
//from			min.tr_billed_kot bkh
//where			bkh.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//;


//--------------------------------------------------------------
//
//date			bill_ix			bill_no		bill_amount
//09/04/99		511000260386	03451			566.00
//17/04/99		511000280362	03889			343.00
//12/05/99		511000339206	05245			1646.00
//14/05/99		511000345088	05355			1692.00				
//
//--------------------------------------------------------------


//// Bill Detail
//
//insert 
//into				min.tr_bill_detl  
//(					bill_detl_ix,   
//           		bill_ix,   
//           		bill_item_slno,   
//           		item_ix,   
//           		item_qnty,   
//           		rate_ix,   
//           		item_rate,   
//           		item_amt,   
//           		disc_rate,   
//           		disc_amt,   
//           		stax_ix,   
//           		stax_rate,   
//           		stax_amt,   
//           		surch_rate,   
//           		surch_amt,   
//           		ltax_ix,   
//           		ltax_rate,   
//           		ltax_amt,   
//           		item_net_amt
//)  
//select			vbd.bill_detl_ix,   
//					vbd.bill_ix,   
//           		vbd.bill_item_slno,   
//           		vbd.item_ix,   
//           		vbd.item_qnty,   
//           		vbd.rate_ix,   
//           		vbd.item_rate,   
//           		vbd.item_amt,   
//           		vbd.disc_rate,   
//           		vbd.disc_amt,   
//           		vbd.stax_ix,   
//           		vbd.stax_rate,   
//           		vbd.stax_amt,   
//           		vbd.surch_rate,   
//           		vbd.surch_amt,   
//           		vbd.ltax_ix,   
//          		vbd.ltax_rate,   
//           		vbd.ltax_amt,   
//           		vbd.item_net_amt  
//from				min.tr_void_bill_detl vbd  
//where				vbd.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//;
//
//commit ;


//delete  
//from					min.tr_void_bill_detl      
//where					min.tr_void_bill_detl.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//;
//
//
//delete     
//from					min.tr_void_bill        
//where					min.tr_void_bill.bill_ix in ( 511000260386, 511000280362, 511000339206, 511000345088 )
//;
//
//
//commit ;
 