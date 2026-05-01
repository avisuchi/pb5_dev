insert into min.df_site (site_ix, site_cd, site_title, site_seq_min, site_seq_max)
	values
	( 9, 'BDM', 'Bardhman', 8000000001, 9000000000);
commit ;

insert into min.xt_xfer_ix( site_ix, seq_currval) 
	values
	( 9, 2008709659 );
commit ;

drop table min.z_tab;

create table min.z_tab as select * from min.xd_xfer_tab where site_ix = 7;
commit ;

update min.z_tab set site_ix = 9;
commit ;

insert into min.xd_xfer_tab
	select * from min.z_tab;
commit ;
drop table min.z_tab;

select site_ix, count(*) from min.xd_xfer_tab group by site_ix;