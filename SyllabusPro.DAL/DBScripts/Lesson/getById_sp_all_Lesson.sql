
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Lesson"
              (
			  pvar_Lessonid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Lessonid" uuid
,course Varchar
,department Varchar
,stage Varchar
,subject Varchar
,unit Varchar
,chapter Varchar
,lessoncode Varchar
,lessonname Varchar
,lessoncontent Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Lesson.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Lesson.Lessonid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,CAST(___Stage.leveltype AS VARCHAR) as stage
,CAST(____Subject.subjectname AS VARCHAR) as subject
,CAST(_____Unit.unitname AS VARCHAR) as unit
,CAST(______Chapter.chaptername AS VARCHAR) as chapter
,Lesson.lessoncode
,Lesson.lessonname
,Lesson.lessoncontent

				 ,Lesson.createduser,Lesson.createddate,Lesson.modifieduser,Lesson.modifieddate
                 
                 
			  FROM  Lesson 
 LEFT OUTER JOIN tenant ON Lesson.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Lesson.course=_Course.Courseid
INNER JOIN Department __Department ON Lesson.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Lesson.stage=___Stage.Stageid
INNER JOIN Subject ____Subject ON Lesson.subject=____Subject.Subjectid
INNER JOIN Unit _____Unit ON Lesson.unit=_____Unit.Unitid
INNER JOIN Chapter ______Chapter ON Lesson.chapter=______Chapter.Chapterid

			  WHERE CAST(Lesson.Lessonid AS Varchar)=pvar_Lessonid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

