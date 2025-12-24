
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Stage"
              (
			  pvar_Stageid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Stageid" uuid
,levelid Varchar
,course Varchar
,department Varchar
,leveltype Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:45 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Stage.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Stage.Stageid
,Stage.levelid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,Stage.leveltype

				 ,Stage.createduser,Stage.createddate,Stage.modifieduser,Stage.modifieddate
                 
                 
			  FROM  Stage 
 LEFT OUTER JOIN tenant ON Stage.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Stage.course=_Course.Courseid
INNER JOIN Department __Department ON Stage.department=__Department.Departmentid

			  WHERE CAST(Stage.Stageid AS Varchar)=pvar_Stageid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

