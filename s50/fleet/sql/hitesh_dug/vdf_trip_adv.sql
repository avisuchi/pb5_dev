drop view min.vdf_trip_adv ;
create view min.vdf_trip_adv 
(	dep_dt, trip_id, route_desc, vehicle_ix, exp_amt, adv_amt,trip_ix	)	as

(select dep_dt,trip_id,route_desc,"min"."tr_trip"."vehicle_ix",

isnull(( select sum( amt ) 
             from min.tr_fa_detl t1 key join min.tr_fa tf1,
                  "min"."df_fa_post"
            where ( t1."ac_ix" = "min"."df_fa_post"."ac_ix" ) and  
                  ( ( upper( "min"."df_fa_post"."module_id" ) = upper( 'd_vehicle_operating_exp') ) ) and
                  tf1.vehicle_ix = "min"."tr_trip"."vehicle_ix" and
                  tf1.trip_id = "min"."tr_trip"."trip_id" ),0) op_exp,


      isnull(( select "min"."df_adv"."adv_amt" 
             from "min"."df_adv"
            where "min"."df_adv"."vehtype_ix" = "min"."df_vehicle"."vehtype_ix" and
                  "min"."df_adv"."route_ix" = "min"."tr_trip"."route_ix" and
                  "min"."df_adv"."from_dt" = 
                          ( select max( "min"."df_adv"."from_dt" ) 
                              from "min"."df_adv"
                             where "min"."df_adv"."vehtype_ix" = "min"."df_vehicle"."vehtype_ix" and
                                   "min"."df_adv"."route_ix" = "min"."tr_trip"."route_ix" and
                                   "min"."df_adv"."from_dt" <= "min"."tr_trip"."dep_dt" )),0) adv_amt,
	"min"."tr_trip"."trip_ix"

from  "min"."df_route",   
        "min"."tr_trip",
			  "min"."df_vehicle"
where    ( "min"."df_route"."route_ix" = "min"."tr_trip"."route_ix" ) 
and			 ( "min"."tr_trip"."vehicle_ix" = "min"."df_vehicle"."vehicle_ix" ) 
group by dep_dt,trip_id,route_desc,"min"."tr_trip"."vehicle_ix", "min"."df_vehicle"."vehtype_ix", "min"."tr_trip"."route_ix","min"."tr_trip"."trip_ix"
);
