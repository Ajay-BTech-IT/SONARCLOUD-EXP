
			  CREATE OR REPLACE FUNCTION  "getById_sp_all_Material"
              (
			  pvar_Materialid Varchar
			  )
              RETURNS TABLE(
                tenantid uuid
,_tenantname Varchar
,"Materialid" uuid
,course Varchar
,department Varchar
,stage Varchar
,subject Varchar
,unit Varchar
,chapter Varchar
,lessoninfo Varchar
,lessoncontent Varchar
,slidescript Varchar
,humanizedscript Varchar
,genimage Varchar
,audio Varchar
,video Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)

                
                
                
                )

              AS $BODY$
                BEGIN
			   
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM*/
			  		 
              RETURN QUERY
			  SELECT  
				 Material.tenantid
,CAST(tenant.firstname||' '|| tenant.lastname AS VARCHAR) as _tenantname
,Material.Materialid
,CAST(_Course.coursename AS VARCHAR) as course
,CAST(__Department.departmentname AS VARCHAR) as department
,CAST(___Stage.leveltype AS VARCHAR) as stage
,CAST(____Subject.subjectname AS VARCHAR) as subject
,CAST(_____Unit.unitname AS VARCHAR) as unit
,CAST(______Chapter.chaptername AS VARCHAR) as chapter
,CAST(_______Lesson.lessonname AS VARCHAR) as lessoninfo
,Material.lessoncontent
,Material.slidescript
,Material.humanizedscript
,Material.genimage
,Material.audio
,Material.video

				 ,Material.createduser,Material.createddate,Material.modifieduser,Material.modifieddate
                 
                 
			  FROM  Material 
 LEFT OUTER JOIN tenant ON Material.tenantid=tenant.tenantid
LEFT OUTER JOIN Course _Course ON Material.course=_Course.Courseid
LEFT OUTER JOIN Department __Department ON Material.department=__Department.Departmentid
LEFT OUTER JOIN Stage ___Stage ON Material.stage=___Stage.Stageid
LEFT OUTER JOIN Subject ____Subject ON Material.subject=____Subject.Subjectid
LEFT OUTER JOIN Unit _____Unit ON Material.unit=_____Unit.Unitid
LEFT OUTER JOIN Chapter ______Chapter ON Material.chapter=______Chapter.Chapterid
LEFT OUTER JOIN Lesson _______Lesson ON Material.lessoninfo=_______Lesson.Lessonid

			  WHERE CAST(Material.Materialid AS Varchar)=pvar_Materialid ;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

