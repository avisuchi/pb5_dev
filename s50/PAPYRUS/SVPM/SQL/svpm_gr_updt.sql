//select count(*) from min.df_acgr o where not exists
//		(select null from min.df_acgroup i where
//		o.acgroup_ix = i.acgroup_ix) ;

//select count(*) from min.df_acgr where acgroup_ix = 1100096281;

//select * from min.df_acgroup where acgroup_ix = 1100093774;

//select * from min.df_acgr where acgroup_ix = 1100096281;

//Select *  from min.df_acgroup where par_acgroup_ix = 1100093774;

//delete  from min.df_acgroup where par_acgroup_ix = 1100093774;

//select count(*) from min.df_acgr o where exists
//		(select null from min.df_acgroup i where
//				i.acgroup_ix = o.acgroup_ix and
//				i.par_acgroup_ix = 1100093774);

delete  from min.df_acgr  where acgroup_ix in  
		(select acgroup_ix from min.df_acgroup  where				
				par_acgroup_ix = 1100093774 );

commit ;

delete  from min.df_acgroup where par_acgroup_ix = 1100093774;

commit ;



