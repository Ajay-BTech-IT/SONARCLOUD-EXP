
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Course"
              (
			  pvar_Courseid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Courseid" uuid
,coursecode Varchar
,coursename Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:46:57 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Course.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Course.Courseid
,Course.coursecode
,Course.coursename

				 ,Course.createduser,Course.createddate,Course.modifieduser,Course.modifieddate
                 
                 
			  FROM  Course 
 LEFT OUTER JOIN tenant ON Course.tenantid=tenant.tenantid

			  WHERE CAST(Course.Courseid AS Varchar)=pvar_Courseid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

