drop table min.df_weather ;

CREATE TABLE "min"."df_weather"
             ("min_uid" varchar(50) NOT NULL DEFAULT current user,
              "min_mid" 		varchar(50)  ,
              "min_stat" 		varchar(50)  ,
              "weather_ix"    numeric(18,0) NOT NULL ,
              "weather_date" 	date not null,
              "co_ix"       	numeric(18,0) ,
              "min_temp" 		numeric(10,2)  ,
				  "max_temp"  		numeric(10,2)  ,
				  "shift"       	varchar(50),
				  "rainfall"  	   numeric(10,2) , 
		  		  "humidity" 	   numeric(10,2)
       		, PRIMARY KEY ("weather_ix"));

grant all on "min"."df_weather" to min_user ; 


alter table "min"."df_weather" add(FOREIGN KEY "co_ix" ("co_ix") REFERENCES "min"."df_co");
