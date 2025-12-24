 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Course"
			  (
				  pvar_Courseid Varchar
			  )
			  RETURNS TABLE(
                coursecode Varchar
,coursename Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Courseid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:46:57 AM*/
               
              RETURN QUERY
			  SELECT 
				 Course.coursecode
,Course.coursename

				 ,Course.createduser,Course.createddate,Course.modifieduser,Course.modifieddate
				 ,Course.tenantid
                 ,Course.Courseid
                    
			  FROM Course
			  WHERE CAST(Course.Courseid AS Varchar)=pvar_Courseid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

