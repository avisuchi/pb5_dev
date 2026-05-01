CREATE  INDEX "rcv_adj_id_fa"
        ON "min"."tr_fa_detl"
        ("rcv_adj_id" );
 
CREATE  INDEX "pay_adj_id_fa"
        ON "min"."tr_fa_detl"
        ("pay_adj_id" );
 
CREATE  INDEX "pa_adj_id_hire"
        ON "min"."tr_hire_pay_detl"
        ("pay_adj_id" );
 
CREATE  INDEX "rcv_adj_id_hire"
        ON "min"."tr_hire_rcv_detl"
        ("rcv_adj_id" );
