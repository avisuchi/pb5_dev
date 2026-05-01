--
drop table df_fa_post
/
Create table df_fa_post      /* to define posting accounts for FA */
( fapost_ix  number(18,0) constraint df_pa_post_FK primary key,
  module_id  varchar2(50),            /* Id strings are hard-code */
  post_id    varchar2(50),            /* in applications */
  pb_ix      number(18,0) constraint df_fa_post_f1
                          references df_pb( pb_ix ), 
                                     /* pb_ix will be defined in row
                                        where post_id is 'pb_ix' */
  ac_ix      number(18,0)  constraint df_fa_post_f2
                             references df_ac( ac_ix ),
                                     /* ac_ix will be defined in row
                                        where post_id is *not* 
                                                   null or '' */
  print_summary
             varchar2(50),           /* to be copied to fa entry */
    constraint df_fa_post_U1 unique ( module_id, post_id )
)
/
grant select on df_fa_post to min_user
/
