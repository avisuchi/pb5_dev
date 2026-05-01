select	(co.co_cd) as co_cd,
			(vh.veh_title) as veh,
			(ty.tyre_no) as tyre_no,
			(tm.d_docno) as docno,
			(tm.d_docdt) as docdt,
			(tm.tyre_status) as tyre_status,
			(tm.tyre_pos) as tyre_pos,
			(tm.d_km_read) as km_read,
			(tm.km_run) as km_run,
			(tm.tyre_mount_ix) as tyre_mount_ix		

from		min.tr_tyre_mount		tm	
			left outer join	min.df_co	co	on	tm.co_ix = co.co_ix	
			left outer join	min.df_veh	vh	on	tm.veh_ix = vh.veh_ix	
			left outer join	min.df_tyre	ty	on	tm.tyre_ix = ty.tyre_ix	

where		(tm.row_status = 'D')		

;