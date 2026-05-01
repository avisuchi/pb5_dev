/* This table must be created first of all at a new site
   Entry is only permitted at one location i.e. Minisoft Office 
   
   Site table
   Warning  : the site table can only be manipulated at one site
              at all other places only copies are be kept
              i.e. do not create the SP at other that 1 (Primary)
              site for an installation
   
   sm 1.1.97
*/
--  seq minval & maxval just for consistency
/
drop table df_site
/
drop table min_log.df_site
/
Create table df_site
( min_uid    number        default UID,   
  min_udt    date          default SYSDATE,
  min_mid    varchar2(50),
  min_stat   varchar2(50),
  site_ix    number(18,0)  constraint site_ix_PK primary key not null,  
  site_cd    char(15)      constraint site_code_U1 unique,
  site_title varchar2(50)  not null,
  site_seq_min number(18,0) not null,
  site_seq_max number(18,0) not null
)
/
grant select on df_site to min_user
/
/****** site update procedures ******/
create or replace procedure df_site_ins 
  ( p_min_mid varchar2,
    p_min_stat varchar2,
    p_site_ix number, 
    p_site_cd char, 
    p_site_title varchar2 )
  is
    site_title_exists exception;
    v_seq_min df_site.site_seq_min%TYPE;
    v_seq_max df_site.site_seq_max%TYPE;
    v_seq_diff constant number := 1000000000;
    v_status  number;
  begin
   
    v_status := is_exist_wocase( 'df_site', 'site_title', p_site_title );
    if ( v_status > 0 ) then
      raise site_title_exists;
    end if;

    v_seq_min := ( ( p_site_ix - 1 ) * v_seq_diff ) + 1;
    v_seq_max := v_seq_min + v_seq_diff - 1;


    insert into df_site 
      ( min_mid, min_stat, 
        site_ix, site_cd, site_title, 
        site_seq_min, site_seq_max )
    values 
      ( p_min_mid, p_min_stat,
        p_site_ix, upper( p_site_cd ), p_site_title,
        v_seq_min, v_seq_max );
  exception
    when site_title_exists then
      raise_application_error ( -20100, 'SITE_TITLE : already exists' );
    when others then
      raise_application_error( -20000, SQLERRM );
end df_site_ins;
/
