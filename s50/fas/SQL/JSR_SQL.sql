//drop table min.df_veh_exp_grp
//;
//create table min.df_veh_exp_grp
//( 	exp_cd			varchar(10),
//	exp_title		varchar(20),
//	primary key		(exp_cd)
//);
//
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('C','CentStr' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('R','Repair' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('M','MiscExp' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('P','Paper' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('O','Oil' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('L','Lubri' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('T','TyreTube' )
//;
//insert into min.df_veh_exp_grp
//(exp_cd,exp_title)
//values
//('F','OvrLdFine' )
//;

drop view min.vdf_vehicle_prft
;
create view min.vdf_vehicle_prft
as
( 	
	select 	exp_title as exp_grp,
				amt as exp_amt,
				vehicle_ix as vehi_ix,
				fa_date as dt,
				min.tr_fa.co_ix as co
	from 		min.tr_fa,
				min.tr_fa_detl,
				min.df_ac,
				min.df_veh_exp_grp
	where		min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix
	and		min.df_ac.ac_ix = min.tr_fa_detl.ac_ix
	and		min.df_ac.veh_exp_grp = min.df_veh_exp_grp.exp_cd
	and		min.df_ac.veh_exp_grp <> 'C'
	
	union all

	select 	exp_title as exp_grp,
				min.tr_fa_item.value as exp_amt,
				min.tr_fa_item.vehicle_ix as vehi_ix,
				fa_date as dt,
				min.tr_fa.co_ix as co
	from 		min.tr_fa,
				min.tr_fa_detl,
				min.tr_fa_item,
				min.df_ac,
				min.df_veh_exp_grp
	where		min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix
	and		min.tr_fa.fa_ix = min.tr_fa_item.vehicle_ix
	and		min.df_ac.ac_ix = min.tr_fa_detl.ac_ix
	and		min.df_ac.veh_exp_grp = min.df_veh_exp_grp.exp_cd
	and		min.df_ac.veh_exp_grp <> 'C'

	union all

	select 	exp_title as exp_grp,
				min.tr_fa_doc.amt as exp_amt,
				min.tr_fa_doc.vehicle_ix as vehi_ix,
				fa_date as dt,
				min.tr_fa.co_ix as co
	from 		min.tr_fa,
				min.tr_fa_detl,
				min.tr_fa_doc,
				min.df_ac,
				min.df_veh_exp_grp
	where		min.tr_fa.fa_ix = min.tr_fa_detl.fa_ix
	and		min.tr_fa.fa_ix = min.tr_fa_doc.fa_ix
	and		min.df_ac.ac_ix = min.tr_fa_detl.ac_ix
	and		min.df_ac.veh_exp_grp = min.df_veh_exp_grp.exp_cd
	and		min.df_ac.veh_exp_grp <> 'C'

	union all

	select 	coalesce(exp_title,ac_cd,'Othr') as exp_grp,
				min.tr_issue.value as exp_amt,
				min.tr_issue.vehicle_ix as vehi_ix,
				docdt as dt,
				min.tr_issue.co_ix as co
	from 		min.tr_issue,
				min.tr_issue_detl,
				min.df_ac,
				min.df_veh_exp_grp
	where		min.tr_issue.issue_ix = min.tr_issue_detl.issue_ix
	and		min.df_ac.ac_ix = min.tr_issue.ac_ix
	and		min.df_ac.veh_exp_grp = min.df_veh_exp_grp.exp_cd

);