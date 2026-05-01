


//update	min.df_acgroup	
//set		acgroup_type = string((isnull(acgroup_type, 0) + 1) )	
//;	
//
//commit ;
//
	

update	min.df_acgr	
set		root_acgroup_ix = 1	
;		

commit	;
