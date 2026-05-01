update min.tr_fa_detl,min.tr_inv
   set min.tr_fa_detl.adj_id = min.tr_inv.adj_ix 
 where min.tr_fa_detl.fa_ix = min.tr_inv.fa_ix
   and min.tr_fa_detl.ac_ix = min.tr_inv.cust_ac_ix ;
commit ;
             
         