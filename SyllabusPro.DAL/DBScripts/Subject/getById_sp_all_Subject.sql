
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Subject"
              (
			  pvar_Subjectid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Subjectid" uuid
,course Varchar
,department Varchar
,stage Varchar
,subjectcode Varchar
,subjectname Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:29:18 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Subject.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Subject.Subjectid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,CAST(___Stage.leveltype AS VARCHAR) as stage
,Subject.subjectcode
,Subject.subjectname

				 ,Subject.createduser,Subject.createddate,Subject.modifieduser,Subject.modifieddate
                 
                 
			  FROM  Subject 
 LEFT OUTER JOIN tenant ON Subject.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Subject.course=_Course.Courseid
INNER JOIN Department __Department ON Subject.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Subject.stage=___Stage.Stageid

			  WHERE CAST(Subject.Subjectid AS Varchar)=pvar_Subjectid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

