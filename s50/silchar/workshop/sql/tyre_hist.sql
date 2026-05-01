select	(ty.tyre_no) as tyre_no,	
			(ty.tyre_size) as tyre_size,	
			(ty.tyre_make) as tyre_make,	
			(tm.tyre_status) as tyre_status,	
			(tm.tyre_pos) as tyre_pos,	
			(tm.m_docno) as docno,	
			(tm.m_docdt) as docdt,	
			(tm.m_km_read) as km_read,	
			(0) as km_run,	
			('Mounted') as trn_ty,	
			(vh.veh_title) as veh,	
			('A') as pos,	
			(tm.tyre_mount_ix) as tyre_mount_ix			

from		min.df_veh				vh,	
			min.df_tyre				ty,	
			min.tr_tyre_mount		tm		

where		(tm.veh_ix = vh.veh_ix)		
and		(tm.tyre_ix = ty.tyre_ix)		
and		(tm.co_ix = :arg_co_ix or :arg_co_ix is null)
and		(tm.veh_ix = :arg_veh_ix or :arg_veh_ix is null)
and		(tm.tyre_ix = :arg_tyre_ix or :arg_tyre_ix is null)
and		(tm.m_docdt >= :arg_fr_date or :arg_fr_date is null)
and		(tm.m_docdt <= :arg_to_date or :arg_to_date is null)	

union all	

select	(ty.tyre_no) as tyre_no,	
			(ty.tyre_size) as tyre_size,	
			(ty.tyre_make) as tyre_make,	
			(tm.tyre_status) as tyre_status,	
			(tm.tyre_pos) as tyre_pos,	
			(tm.d_docno) as docno,	
			(tm.d_docdt) as docdt,	
			(tm.d_km_read) as km_read,	
			(tm.km_run) as km_run,	
			('Dismounted') as trn_ty,	
			(vh.veh_title) as veh,	
			('B') as pos,	
			(tm.tyre_mount_ix) as tyre_mount_ix			

from		min.df_veh				vh,	
			min.df_tyre				ty,	
			min.tr_tyre_mount		tm		

where		(tm.veh_ix = vh.veh_ix)		
and		(tm.tyre_ix = ty.tyre_ix)		
and		(tm.co_ix = :arg_co_ix or :arg_co_ix is null)
and		(tm.veh_ix = :arg_veh_ix or :arg_veh_ix is null)
and		(tm.tyre_ix = :arg_tyre_ix or :arg_tyre_ix is null)
and		(tm.d_docdt >= :arg_fr_date or :arg_fr_date is null)
and		(tm.d_docdt <= :arg_to_date or :arg_to_date is null)	

;

