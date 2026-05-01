CREATE TABLE "min"."df_image"
                     ("image_ix" numeric(18,0) NOT NULL ,
							"project_ix" numeric(18,0) NOT NULL,
							"project_data_ix" numeric(18,0) NOT NULL,
							"image_title" varchar(50) NOT NULL ,
							"image_type" varchar(20),
                     "ole_blob" long binary, 
							"image_height" numeric(9,0),
							"image_width"  numeric(9,0),            
        PRIMARY KEY ("image_ix"));
grant all on "min"."df_image" to min_user;

create unique index df_image_pdata_itype on min.df_image( project_data_ix , image_type );
