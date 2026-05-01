select	(ih.inchal_ix) as memo_ix,
			max(ih.inchal_memono) as memo_no,
			max(ih.inchal_memodt) as memo_dt,
			max(id.qlty_ix) as qlty_ix,	
			max(ql.qlty_title) as qlty_title,
			sum(id.qlty_qnty) as net_wt,
			sum(id.assessable_value) as ass_val,	
			(are2.are2_no) as are2_no,	
			max(are2.qnty) as qnty_issue,	
			max(are2.wastage) as wastage					

from		min.df_qlty					ql,
			min.tr_inchal_st			ih,	
			min.tr_inchal_item_st	id,			
			(	select	(ih.tax_slno) as are2_no,   
							(md.mill_chal_no) as memo_no,	
							max(md.mill_dt) as memo_dt,	
							sum(md.mill_qnty) as qnty,	
							sum(md.wastage) as wastage	
				from		min.tr_inv					ih,   
							min.tr_inv_mill_detl		md	
				
				where		(ih.inv_ix = md.inv_ix)	
				and  		(ih.ldg_type_no = '61') 	
				group by ih.tax_slno, md.mill_chal_no			
			) as are2	
			
where		(ih.inchal_ix = id.inchal_ix) 
and		(id.qlty_ix = ql.qlty_ix)	
and		(substr(ql.qlty_mill_code,2,1)='9')		
and		(ih.inchal_memono = are2.memo_no)
and		(ih.inchal_memodt = are2.memo_dt)
and		(ih.inchal_memodt >= date('2003/10/01'))   
and		(ih.inchal_memodt <= date('2004/03/31'))	
group by	ih.inchal_ix, are2.are2_no			

;	


