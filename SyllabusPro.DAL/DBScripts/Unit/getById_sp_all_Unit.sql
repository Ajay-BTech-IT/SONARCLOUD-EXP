
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Unit"
              (
			  pvar_Unitid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Unitid" uuid
,course Varchar
,department Varchar
,stage Varchar
,subject Varchar
,unitcode Varchar
,unitname Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:41:33 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Unit.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Unit.Unitid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,CAST(___Stage.leveltype AS VARCHAR) as stage
,CAST(____Subject.subjectname AS VARCHAR) as subject
,Unit.unitcode
,Unit.unitname

				 ,Unit.createduser,Unit.createddate,Unit.modifieduser,Unit.modifieddate
                 
                 
			  FROM  Unit 
 LEFT OUTER JOIN tenant ON Unit.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Unit.course=_Course.Courseid
INNER JOIN Department __Department ON Unit.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Unit.stage=___Stage.Stageid
INNER JOIN Subject ____Subject ON Unit.subject=____Subject.Subjectid

			  WHERE CAST(Unit.Unitid AS Varchar)=pvar_Unitid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

