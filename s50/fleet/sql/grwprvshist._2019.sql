// york issue


drop table min.tmp_veh_rep ;

create table min.tmp_veh_rep 
(	docdt	    				date						,		
	vehicle_no				varchar(50)				,
	item_cd					varchar(50)				,	
	item_title				varchar(50)				,	
	vehicle_ix				numeric(18,0)			,
	item_ix					numeric(18,0)			,
	kms						numeric(18,2)			,
	qnty						numeric(18,3)			
	 );

grant all on min.tmp_veh_rep to min_user	;

create index "tmp_vh_item" 
	on min.tmp_veh_rep (vehicle_ix,item_ix)	;
	

insert into min.tmp_veh_rep 
					(docdt,
					 vehicle_no,
					 item_cd,
					 item_title,
					 vehicle_ix,
					 item_ix,
					 kms,
					 qnty)
				(select  (issue.docdt) as dt,
				(df_vehicle.vehicle_no) as veh_no,
				(df_item.item_cd) as item_cd,
				(df_item.item_title) as item_title,
				(df_vehicle.vehicle_ix) as veh_ix,
				(df_item.item_ix) as item_ix,
				((select sum(billing_km) from min.tr_trip as t1 key join min.df_route as r1
					 where t1.vehicle_ix = issue.vehicle_ix and dep_dt between docdt and '2019-03-31')+kms) as kms ,
					(issue.qnty)as qnty
				from
						(select docdt,vehicle_ix,tr_issue_detl.item_ix,0,qnty 
						from min.tr_issue_detl key join min.tr_issue key join min.df_item 
						where tr_issue_detl.part_no is null 
						and min.tr_issue_detl.qnty >= isnull(min.df_item.min_repair_qnty ,0)
						and min.tr_issue.docdt <= '2019-03-31'
						and min.tr_issue.docdt >= '2018-04-01'
						union all 
						select fa_date,vehicle_ix,tr_fa_item.item_ix,0,qnty 
						from min.tr_fa_item key join min.tr_fa key join min.df_item 
						where tr_fa_item.part_no is null and
						min.tr_fa_item.qnty >= isnull(min.df_item.min_repair_qnty ,0)
						and min.tr_fa.fa_date >= '2018-04-01'
						and min.tr_fa.fa_date <= '2019-03-31'
						union all 
						select date_repair,vehicle_ix,tr_prev_repair.item_ix,kms,qnty
						from min.tr_prev_repair,
							 min.df_item 
						where tr_prev_repair.part_no is null 
						and min.tr_prev_repair.item_ix = min.df_item.item_ix
						and min.tr_prev_repair.qnty >= isnull(min.df_item.min_repair_qnty ,0)
						and min.tr_prev_repair.date_repair <= '2019-03-31'
						group by date_repair,vehicle_ix,tr_prev_repair.item_ix,kms,qnty)
						as issue
						(docdt,vehicle_ix,item_ix,kms,qnty),
						min.df_item,min.df_vehicle 
						where issue.item_ix = df_item.item_ix and 
						issue.vehicle_ix = df_vehicle.vehicle_ix and
						(prev_repair = 'Y',90));
commit ;
==============================================================
  SELECT  tmp_veh_rep.item_cd  item_cd,   
          	tmp_veh_rep.item_title  item_title,   
          	tmp_veh_rep.vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   tmp_veh_rep.vehicle_ix,   
   	      tmp_veh_rep.item_ix ,
	(tmp_veh_rep.kms) kms ,
	qnty	
    FROM   min.tmp_veh_rep

where 	docdt = ( select max( docdt ) from min.tmp_veh_rep vr
                    where vr.vehicle_ix = tmp_veh_rep.vehicle_ix and
                          vr.item_ix = tmp_veh_rep.item_ix )  
ORDER BY 3,2,4 ASC ; 

===============================================================
drop table min.tmp_veh_rep_tyre ;// check york cases as part no

create table min.tmp_veh_rep_tyre 
(	docno						varchar(50)				,
	docdt	    				date						,		
	vehicle_no				varchar(50)				,
	item_title				varchar(50)				,	
	vehicle_ix				numeric(18,0)			,
	item_ix					numeric(18,0)			,
	part_no					varchar(50)				,
	dt_dismount				date						,	
	kms						numeric(18,2)			
	 );

grant all on min.tmp_veh_rep_tyre to min_user	;

create index "tmp_part_no" 
	on min.tmp_veh_rep_tyre (part_no)	;


insert into min.tmp_veh_rep_tyre 
					(docno,
					 docdt,
					 vehicle_no,
					 item_title,
					 vehicle_ix,
					 item_ix,
					 part_no,				
   		       dt_dismount,
					 kms)
	( SELECT "min"."vtr_part_no"."docno",   
         "min"."vtr_part_no"."docdt",   
         "min"."df_vehicle"."vehicle_no",   
         "min"."df_item"."item_title", 
			"min"."df_vehicle"."vehicle_ix",
          "min"."df_item"."item_ix", 
         "min"."vtr_part_no"."part_no",   
         "min"."tr_tyre_dismount"."date_dismounted",   
        isnull((select sum(billing_km) from min.tr_trip as t1 key join min.df_route as r1
			 where t1.vehicle_ix = "min"."vtr_part_no".vehicle_ix and 
			 		 dep_dt between "min"."vtr_part_no"."docdt" and "min"."tr_tyre_dismount"."date_dismounted"),0)+ isnull("min"."vtr_part_no"."kms",0) as kms 
    FROM "min"."vtr_part_no"  LEFT OUTER JOIN "min"."tr_tyre_dismount"  ON "min"."vtr_part_no"."vehicle_ix" = "min"."tr_tyre_dismount"."vehicle_ix" 
				AND "min"."vtr_part_no"."part_no" = "min"."tr_tyre_dismount"."part_no",   
         "min"."df_vehicle",   
         "min"."df_item"   
   WHERE ( "min"."df_vehicle"."vehicle_ix" = "min"."vtr_part_no"."vehicle_ix" ) and  
         ( "min"."df_item"."item_ix" = "min"."vtr_part_no"."item_ix" )and
		//	( "min"."vtr_part_no"."part_no" = 'YORK')and
			( "min"."tr_tyre_dismount"."date_dismounted" is not null)and
			( "min"."tr_tyre_dismount"."date_dismounted" <= '2019-03-31')and
			( "min"."vtr_part_no"."docdt" <= '2019-03-31')


union all

 SELECT "min"."vtr_part_no"."docno",   
         "min"."vtr_part_no"."docdt",   
         "min"."df_vehicle"."vehicle_no",   
         "min"."df_item"."item_title", 
			"min"."df_vehicle"."vehicle_ix",
          "min"."df_item"."item_ix", 
         "min"."vtr_part_no"."part_no",   
         "min"."tr_tyre_dismount"."date_dismounted",          isnull((select sum(billing_km) from min.tr_trip as t1 key join min.df_route as r1
			 where t1.vehicle_ix = "min"."vtr_part_no".vehicle_ix and 
			 		 dep_dt between "min"."vtr_part_no"."docdt" and '2019-03-31' ),0)+ isnull("min"."vtr_part_no"."kms",0) as kms 
    FROM "min"."vtr_part_no"  LEFT OUTER JOIN "min"."tr_tyre_dismount"  ON "min"."vtr_part_no"."vehicle_ix" = "min"."tr_tyre_dismount"."vehicle_ix" AND "min"."vtr_part_no"."part_no" = "min"."tr_tyre_dismount"."part_no",   
         "min"."df_vehicle",   
         "min"."df_item"
   WHERE ( "min"."df_vehicle"."vehicle_ix" = "min"."vtr_part_no"."vehicle_ix" ) and  
         ( "min"."df_item"."item_ix" = "min"."vtr_part_no"."item_ix" )and
			( "min"."vtr_part_no"."docdt" <= '2019-03-31')and
		//	( "min"."vtr_part_no"."part_no" = 'YORK')and
			( "min"."tr_tyre_dismount"."date_dismounted" is null) )
;

commit ;
==========================================================
SELECT  	item_title  item_title,   
          	vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   vehicle_ix,   
   	      item_ix ,
	part_no,
	(select sum(kms)skm from min.tmp_veh_rep_tyre vkm
		where vkm.part_no =  min.tmp_veh_rep_tyre.part_no
		group by 	vkm.part_no)tot_km
    FROM   min.tmp_veh_rep_tyre
where 	docdt = ( select max( docdt ) from min.tmp_veh_rep_tyre vr
                    where vr.part_no = tmp_veh_rep_tyre.part_no )  
;
============================================================

 SELECT 		
          	tmp_veh_rep.item_title  item_title,   
          	tmp_veh_rep.vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   tmp_veh_rep.vehicle_ix,   
   	      tmp_veh_rep.item_ix ,
				(tmp_veh_rep.kms) kms,
				null as part_no
    FROM   min.tmp_veh_rep

where 	docdt = ( select max( docdt ) from min.tmp_veh_rep vr
                    where vr.vehicle_ix = tmp_veh_rep.vehicle_ix and
                          vr.item_ix = tmp_veh_rep.item_ix )  

union all
	
SELECT  		item_title  item_title,   
          	vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   vehicle_ix,   
   	      item_ix ,
				(select sum(kms)skm from min.tmp_veh_rep_tyre vkm
					where vkm.part_no =  min.tmp_veh_rep_tyre.part_no
					group by 	vkm.part_no)tot_km,
				part_no
    FROM   min.tmp_veh_rep_tyre
where 	docdt = ( select max( docdt ) from min.tmp_veh_rep_tyre vr
                    where vr.part_no = tmp_veh_rep_tyre.part_no )  
;
===================================================================
drop table min.tmp_net_veh_rep ;

create table min.tmp_net_veh_rep 
(	docdt	    				date						,		
	vehicle_no				varchar(50)				,
	item_title				varchar(50)				,	
	vehicle_ix				numeric(18,0)			,
	item_ix					numeric(18,0)			,
	kms						numeric(18,2)			,
	part_no					varchar(50)				,
	qnty						numeric(18,3)						
	 );

grant all on min.tmp_net_veh_rep to min_user	;

create index "tmp_vh_net_item" 
	on min.tmp_net_veh_rep (vehicle_ix,item_ix)	;
	

insert into min.tmp_net_veh_rep 
					(item_title,	
					 vehicle_no,
					 docdt,
					 vehicle_ix,					 
					item_ix,					 
					 kms,
					part_no,
					qnty	)

	( SELECT tmp_veh_rep.item_title  item_title,   
          	tmp_veh_rep.vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   tmp_veh_rep.vehicle_ix,   
   	      tmp_veh_rep.item_ix ,
				(tmp_veh_rep.kms) kms,
				null as part_no,
				qnty
    FROM   min.tmp_veh_rep

where 	docdt = ( select max( docdt ) from min.tmp_veh_rep vr
                    where vr.vehicle_ix = tmp_veh_rep.vehicle_ix and
                          vr.item_ix = tmp_veh_rep.item_ix )  

union all
	
SELECT  		item_title  item_title,   
          	vehicle_no  vehicle_no,   
         	docdt max_docdt,   
      	   vehicle_ix,   
   	      item_ix ,
				(select sum(kms)skm from min.tmp_veh_rep_tyre vkm
					where vkm.part_no =  min.tmp_veh_rep_tyre.part_no
					group by 	vkm.part_no)tot_km,
				part_no,
				0
    FROM   min.tmp_veh_rep_tyre
where 	docdt = ( select max( docdt ) from min.tmp_veh_rep_tyre vr
                    where vr.part_no = tmp_veh_rep_tyre.part_no ))  
;
commit ;
================================================================================
truncate table "min"."tr_prev_repair"  ;
commit
;

INSERT INTO "min"."tr_prev_repair" 

			(min_uid,   
         min_mid,   
         min_stat,   
         prev_repair_ix,   
         vehicle_ix,   
     		item_ix,   
         kms,   
        date_repair,   
        narration,   
        part_no,   
        qnty)
  (select 	'min' ,
			'auto_update_19',-- check
			null,
			null,
        "min"."tmp_net_veh_rep"."vehicle_ix",  
        "min"."tmp_net_veh_rep"."item_ix", 
		  isnull("min"."tmp_net_veh_rep"."kms",0),    
		  "min"."tmp_net_veh_rep"."docdt",   
        "min"."tmp_net_veh_rep"."vehicle_no",   
        "min"."tmp_net_veh_rep"."part_no" ,
		  "min"."tmp_net_veh_rep"."qnty"
   from "min"."tmp_net_veh_rep"
where  ("min"."tmp_net_veh_rep"."vehicle_no" not like 'Z%')  )
;
commit ;
delete from min.tr_prev_repair
where date_repair >= '2019-04-01'  -- check
;
commit
;