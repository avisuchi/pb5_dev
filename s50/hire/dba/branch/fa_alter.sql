//	//	fa_alter.sql To Be Executed At All Branches	//	//

//	//	Latest Updation On : 19th Sep 2002



alter table	minsys.min_const		
modify	const_value				varchar(2000)	
;

alter table	min.tr_tds_certi				
add	
(	
	tds_per_itpa_no				varchar(50)							
);		

alter table	min.tr_tds_certi				
modify	tds_circle				varchar(200)	
;
 
