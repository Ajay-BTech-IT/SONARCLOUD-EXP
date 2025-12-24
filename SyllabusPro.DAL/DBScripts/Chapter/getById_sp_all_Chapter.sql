
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Chapter"
              (
			  pvar_Chapterid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Chapterid" uuid
,course Varchar
,department Varchar
,stage Varchar
,subject Varchar
,unitname Varchar
,chaptercode Varchar
,chaptername Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:42 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Chapter.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Chapter.Chapterid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,CAST(___Stage.leveltype AS VARCHAR) as stage
,CAST(____Subject.subjectname AS VARCHAR) as subject
,CAST(_____Unit.unitname AS VARCHAR) as unitname
,Chapter.chaptercode
,Chapter.chaptername

				 ,Chapter.createduser,Chapter.createddate,Chapter.modifieduser,Chapter.modifieddate
                 
                 
			  FROM  Chapter 
 LEFT OUTER JOIN tenant ON Chapter.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Chapter.course=_Course.Courseid
INNER JOIN Department __Department ON Chapter.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Chapter.stage=___Stage.Stageid
INNER JOIN Subject ____Subject ON Chapter.subject=____Subject.Subjectid
INNER JOIN Unit _____Unit ON Chapter.unitname=_____Unit.Unitid

			  WHERE CAST(Chapter.Chapterid AS Varchar)=pvar_Chapterid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

