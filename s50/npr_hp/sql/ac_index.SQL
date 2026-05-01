DROP INDEX df_ac.ac_cd;
 
CREATE UNIQUE INDEX ac_co_cd
        ON min.df_ac
        (ac_cd ,
       co_ix );
