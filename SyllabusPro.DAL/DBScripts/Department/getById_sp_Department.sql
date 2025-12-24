 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Department"
			  (
				  pvar_Departmentid Varchar
			  )
			  RETURNS TABLE(
                course uuid
,departmentcode Varchar
,departmentname Varchar
,departmenthead Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Departmentid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:47:05 AM*/
               
              RETURN QUERY
			  SELECT 
				 Department.course
,Department.departmentcode
,Department.departmentname
,Department.departmenthead

				 ,Department.createduser,Department.createddate,Department.modifieduser,Department.modifieddate
				 ,Department.tenantid
                 ,Department.Departmentid
                    
			  FROM Department
			  WHERE CAST(Department.Departmentid AS Varchar)=pvar_Departmentid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

