alter table min.df_asset_addcost
add
(
curr_ix numeric(20),
curr_exc_rt numeric(17,5),
curr_val	numeric(15,3)
);

 
CREATE UNIQUE INDEX "doc_title"
        ON "min"."df_doc"
        ("doc_title" );
