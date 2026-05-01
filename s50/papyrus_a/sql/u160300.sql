ALTER TABLE min.tr_inv ADD (freight_rbt_rate numeric(10,2) NULL,
       freight_rbt_amt numeric(10,2) NULL);

ALTER TABLE min.tr_inv_item ADD freight_rbt_amt numeric(10,2) NULL;

