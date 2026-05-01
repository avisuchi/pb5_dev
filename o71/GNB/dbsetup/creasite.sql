--insert into min.df_site (site_ix, site_cd, site_title, site_seq_min, site_seq_max)
--	values
--	( 2, 'RNM', 'R.N.Mukherjee Rd.', 1000000001, 2000000000);
--commit ;

--insert into min.xt_xfer_ix( site_ix, seq_currval) 
--	values
--	( 2, 2006166258 );
--commit ;

--create table min.z_tab as select * from min.xd_xfer_tab where site_ix = 7;
--commit ;

--update min.z_tab set site_ix = 2;
--commit ;

--insert into min.xd_xfer_tab
--	select * from min.z_tab;
--commit ;
--drop table min.z_tab;

--select site_ix, count(*) from min.xd_xfer_tab group by site_ix;