
drop view	min.vtr_item_issue	;

create view	min.vtr_item_issue
(	tr_type, docno, docdt, vehicle_ix, item_ix, kms	)	as
(	
	select	'I', docno, docdt, vehicle_ix, tr_issue_detl.item_ix, 0
	from		min.tr_issue_detl key join min.tr_issue key join min.df_item
//	where		(tr_issue_detl.qnty > isnull(df_item.min_repair_qnty,0), 13)

	union all 

	select	'F', ref_no, fa_date, vehicle_ix, tr_fa_item.item_ix, 0
	from 		min.tr_fa_item key join min.tr_fa key join min.df_item
 	where		(tr_fa_item.qnty > isnull(df_item.min_repair_qnty,0), 13)
  
	union all
 
	select	'O', 'prev_repair', date_repair, vehicle_ix, tr_prev_repair.item_ix, kms
	from		min.tr_prev_repair key join min.df_item 
	group by  date_repair, vehicle_ix, tr_prev_repair.item_ix, kms
);

grant all on min.vtr_item_issue to min_user ;

drop view	min.vtr_part_no	;
 
create view	min.vtr_part_no
(	tr_type, part_no, docno, docdt, vehicle_ix, item_ix, kms	)	as	
(	
	select	'I', part_no, docno, docdt, vehicle_ix, item_ix, 0
 	from		min.tr_issue_detl key join min.tr_issue
 	where		part_no is not null and trim( part_no ) <> ''
	 
  	union all	

	select	'F', part_no, ref_no, fa_date, vehicle_ix, item_ix, 0
	from		min.tr_fa_item key join min.tr_fa
	where		part_no is not null and trim( part_no ) <> ''	
 
	union all 	

	select	'O', part_no, 'prev_repair', date_repair, vehicle_ix, item_ix, kms
	from		min.tr_prev_repair
	where		part_no is not null and trim( part_no ) <> ''	
	group by part_no, date_repair, vehicle_ix, item_ix, kms
);

grant all on min.vtr_part_no to min_user ;
