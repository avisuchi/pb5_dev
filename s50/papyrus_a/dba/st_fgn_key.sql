//Additional Surch in Sale Tax

//select  i.st_ix from min.tr_inv i where 
//	not exists(select null from min.df_st s where s.st_ix = i.st_ix);


//INSERT INTO min.df_st  
//         ( st_ix,   
//           st_title,
//           prn_no )  
//  VALUES (   
//           517000037739,   
//           ' ',   
//           1)  ;

//ALTER TABLE MIN.TR_INV ADD FOREIGN KEY "st_ix" ("st_ix"
//       ) REFERENCES "min"."df_st"
//       ON DELETE  RESTRICT ;

alter table min.df_st add ( add_st_sc_rate numeric(12,2))
;

alter table min.tr_inv add ( add_st_sc_rate numeric(12,2),add_st_sc_amt numeric(12,2))
;
