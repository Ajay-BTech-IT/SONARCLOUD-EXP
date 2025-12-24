 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_tenant"
			  (
				  pvar_tenantid Varchar
			  )
			  RETURNS TABLE(
                firstname Varchar
,lastname Varchar
,username Varchar
,userrole Varchar
,userpassword Varchar
,emailid Varchar
,mobilenumber Varchar
,passwordkey Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                ,tenantid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:22:45 AM*/
               
              RETURN QUERY
			  SELECT 
				 tenant.firstname
,tenant.lastname
,tenant.username
,tenant.userrole
,tenant.userpassword
,tenant.emailid
,tenant.mobilenumber
,tenant.passwordkey

				 ,tenant.createduser,tenant.createddate,tenant.modifieduser,tenant.modifieddate
				 
                 ,tenant.tenantid
                    
			  FROM tenant
			  WHERE CAST(tenant.tenantid AS Varchar)=pvar_tenantid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

