grant connect to min identified by "min" ;
grant dba to min ;
grant connect to minsys identified by "minsys" ;
grant resource to minsys ;

grant connect to min_dev ;
grant group to min_dev ;

grant connect to min_user ;
grant group to min_user ;

grant membership in group min_user to min_dev ;

grant connect to sm identified by "sm" ;
grant resource to sm ;
grant dba to sm ;
grant membership in group min_dev to sm ;

grant connect to mau identified by "mau" ;
grant membership in group min_user to mau ;

grant connect to minisoft identified by "minisoft" ;
grant resource to minisoft ;
grant membership in group min_dev to minisoft ;
