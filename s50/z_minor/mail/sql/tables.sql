create table min.df_address
	(
 		min_uid			varchar(50)		not null	default current user	,
		min_mid			varchar(50)												,
		min_stat			varchar(50)												,
		mail_ix   		numeric(18,0)	not null								,
		surname   		varchar(60) 											,
		firstname		varchar(60)												,
		address			varchar(200)											,	
		city				varchar(50) 											,
		pin				numeric(100,0)											,
		primary key ( mail_ix )
	);

grant all on min.df_address to min_user ;

create table min.df_city
	(
 		min_uid			varchar(50)		not null	default current user	,
		min_mid			varchar(50)												,
		min_stat			varchar(50)												,
		city_ix   		numeric(18,0)	not null								,
		city   			varchar(60) 											,
		state				varchar(100)											,
		region			varchar(100)											,	
		primary key ( city_ix )
	);

grant all on min.df_city to min_user ;

create table min.df_state
	(
 		min_uid			varchar(50)		not null	default current user	,
		min_mid			varchar(50)												,
		min_stat			varchar(50)												,
		state_ix   		numeric(18,0)	not null								,
		state				varchar(100)											,
		primary key ( state_ix )
	);

grant all on min.df_state to min_user ;

CREATE TABLE min.df_co
    (
		min_uid varchar(50) NOT NULL											,
      min_mid varchar(50) 														,
      min_stat varchar(50) 													,
      co_ix numeric(20,0) NOT NULL primary key							,
      co_cd varchar(15) NOT NULL												,
      co_title varchar(100) NOT NULL										,
      address varchar(200)													 	,
      itax varchar(50) 															,
      stax varchar(200) 														,
      notes varchar(500) 														,
      co_group_ix numeric(20,0)
	 );
 
CREATE UNIQUE INDEX df_co unique (co_cd)
      ON min.df_co
		(co_cd );

grant all on min.df_co to min_user ;

CREATE TABLE min.df_co_group
    (
		min_uid varchar(50) NOT NULL											,
      min_mid varchar(50) 														,
      min_stat varchar(50) 													,
      co_group_ix numeric(20,0) NOT NULL primary key					,
      co_group_cd varchar(20) 												,
      co_group_title varchar(100) 											,
       notes varchar(200) 
	);
 
grant all on min.df_co_group to min_user ;