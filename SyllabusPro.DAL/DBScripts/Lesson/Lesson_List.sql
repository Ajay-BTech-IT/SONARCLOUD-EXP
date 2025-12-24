
			  CREATE OR REPLACE FUNCTION  "Lesson_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_stage Varchar(1024)
,pvar_subject Varchar(1024)
,pvar_unit Varchar(1024)
,pvar_chapter Varchar(1024)
,pvar_lessoncode Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Lessonid uuid
,course uuid,course_master Varchar,department uuid,department_master Varchar,stage uuid,stage_master Varchar,subject uuid,subject_master Varchar,unit uuid,unit_master Varchar,chapter uuid,chapter_master Varchar,lessoncode Varchar,lessonname Varchar,lessoncontent Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM*/
			  		
                SELECT  SPLIT_PART(pvar_tenantid, '|', 1),SPLIT_PART(pvar_tenantid, '|', 2) into lstr_usersid,pvar_tenantid;
		        
                if(pvar_tenantid is null or pvar_tenantid='' or pvar_tenantid='00000000-0000-0000-0000-000000000000')	
				then
                    SELECT STRING_TO_ARRAY(viewertenantids, ',') into lvar_tenantid
				    FROM users where users.usersid::varchar=lstr_usersid;	
                    if(lvar_tenantid is NULL)
					then 
						SELECT array_agg(tenant.tenantid) INTO lvar_tenantid FROM tenant;
               
					end if;
                else 
				  lvar_tenantid=ARRAY[pvar_tenantid];
                end if;
                lvar_tenantid := lvar_tenantid || ARRAY[''::character varying] || ARRAY['00000000-0000-0000-0000-000000000000'::character varying];



              
                RETURN QUERY
				SELECT  
				Lesson.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Lesson.Lessonid
,Lesson.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Lesson.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Lesson.stage
,CAST(___Stage.leveltype AS VARCHAR) as stage_master
,Lesson.subject
,CAST(____Subject.subjectname AS VARCHAR) as subject_master
,Lesson.unit
,CAST(_____Unit.unitname AS VARCHAR) as unit_master
,Lesson.chapter
,CAST(______Chapter.chaptername AS VARCHAR) as chapter_master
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

				WHERE (lvar_tenantid is null or COALESCE(cast(Lesson.tenantid as varchar), '') = Any(lvar_tenantid)) AND Lesson.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Lesson.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Lesson.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Lesson.stage as VARCHAR)=pvar_stage)
AND (pvar_subject is null or pvar_subject ='0' or LENGTH(CAST(pvar_subject as Varchar))=0 or CAST(Lesson.subject as VARCHAR)=pvar_subject)
AND (pvar_unit is null or pvar_unit ='0' or LENGTH(CAST(pvar_unit as Varchar))=0 or CAST(Lesson.unit as VARCHAR)=pvar_unit)
AND (pvar_chapter is null or pvar_chapter ='0' or LENGTH(CAST(pvar_chapter as Varchar))=0 or CAST(Lesson.chapter as VARCHAR)=pvar_chapter)
AND (pvar_lessoncode is null or pvar_lessoncode ='0' or LENGTH(CAST(pvar_lessoncode as Varchar))=0 or CAST(Lesson.lessoncode as VARCHAR)=pvar_lessoncode)

				 ORDER BY Lesson.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

