select	(cn.cons_no) as cons_no,	
			(cn.cons_dt) as cons_dt,	
			(fc.city_title) as fr_city,	
			(tc.city_title) as to_city,	
			(cn.pkg_method) as pkg_method,	
			(cn.pkt_contain) as pkt_contain,	
			(cn.pkt_nos) as pkt_nos,	
			(cn.tot_wgt) as wgt,	
			(cn.wgt_uom) as uom,	
			(cn.tot_amt) as amt,	
			(cons_no||'; Dt.:'||dateformat(cons_dt, 'dd.mm.yy')||'; Nos:'||pkt_nos||'; '||pkg_method||'; '||pkt_contain||'; '||wgt||' '||uom||'; '||fr_city||'-'||to_city||';') as details,		
			(cn.cons_ix) as cons_ix							

from		min.tr_cons			cn,			
			min.df_city			fc,	
			min.df_city			tc		

where		(cn.fr_city_ix = fc.city_ix)	
and		(cn.to_city_ix = tc.city_ix)	
and		not exists	(	select	null	
								from		min.tr_manifest_detl		md		
								where		md.cons_ix = cn.cons_ix		
							)	

union all	

select	(cn.cons_no) as cons_no,	
			(cn.cons_dt) as cons_dt,	
			(fc.city_title) as fr_city,	
			(tc.city_title) as to_city,	
			(cn.pkg_method) as pkg_method,	
			(cn.pkt_contain) as pkt_contain,	
			(cn.pkt_nos) as pkt_nos,	
			(cn.tot_wgt) as wgt,	
			(cn.wgt_uom) as uom,	
			(cn.tot_amt) as amt,	
			(cons_no||'; Dt.:'||dateformat(cons_dt, 'dd.mm.yy')||'; Nos:'||pkt_nos||'; '||pkg_method||'; '||pkt_contain||'; '||wgt||' '||uom||'; '||fr_city||'-'||to_city||';') as details,		
			(cn.cons_ix) as cons_ix							

from		min.tr_cons					cn,			
			min.df_city					fc,	
			min.df_city					tc,	
			(	select	md1.unload_dt,
							md1.cons_ix,	
							md1.to_city_ix	
				from		min.tr_manifest_detl		md1
				where		(md1.manifest_dt = (	select	max(md2.manifest_dt)	
														from	 	min.tr_manifest_detl		md2		
														where		md2.cons_ix = md1.cons_ix	
														and		md2.manifest_dt <= date(:arg_date)	
													)	
							)
			)	md					

where		(cn.fr_city_ix = fc.city_ix)	
and		(cn.to_city_ix = tc.city_ix)	
and		(cn.cons_ix = md.cons_ix)	
and		(cn.to_city_ix <> md.to_city_ix)		

order by 1		


;	

