alter table min.df_ac		
    add foreign key acsl_gr_ix (acsl_gr_ix)
       references min.df_acsl_gr (acsl_gr_ix);
