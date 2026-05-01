alter table min.tr_prog_detl modify lifting_dt datetime ;

alter table min.tr_placement modify pl_dt datetime ;

alter table min.tr_placement_detl add(pl_dt datetime,
												  exit_dt datetime)		 ;



update min.tr_placement_detl 
set pl_dt = (select pl_dt from min.tr_placement where min.tr_placement.placement_ix = min.tr_placement_detl.placement_ix)
where pl_dt is null ;


commit ;



alter table min.tr_prog_detl add(inv_no varchar(20),
											veh_no varchar(20) ,
											vehicle_ix numeric(18,0));	