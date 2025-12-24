
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Department"
              (
			  pvar_Departmentid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Departmentid" uuid
,course Varchar
,departmentcode Varchar
,departmentname Varchar
,departmenthead Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:47:05 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Department.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Department.Departmentid
,CAST(_Course.coursename AS VARCHAR) as course
,Department.departmentcode
,Department.departmentname
,Department.departmenthead

				 ,Department.createduser,Department.createddate,Department.modifieduser,Department.modifieddate
                 
                 
			  FROM  Department 
 LEFT OUTER JOIN tenant ON Department.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Department.course=_Course.Courseid

			  WHERE CAST(Department.Departmentid AS Varchar)=pvar_Departmentid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

