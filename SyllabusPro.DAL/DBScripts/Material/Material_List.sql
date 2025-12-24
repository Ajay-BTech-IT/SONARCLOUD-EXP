
			  CREATE OR REPLACE FUNCTION  "Material_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_stage Varchar(1024)
,pvar_subject Varchar(1024)
,pvar_unit Varchar(1024)
,pvar_chapter Varchar(1024)
,pvar_lessoninfo Varchar(1024)
,pvar_pagesize integer
,pvar_pagenumber integer
,pvar_searchterm varchar
,pvar_sort_fields json



                )
			  RETURNS json
			  AS $BODY$
               declare local_sortcolumn_array text[] = (
	                select array_agg(col) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)
                );
                declare local_sortorder_array text[] = (
	                select array_agg(dir) from json_to_recordset(pvar_sort_fields) as x(col text, dir text)	
                );          
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;  
               
          	  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM*/
			  		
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




                    if(pvar_searchterm is not null and LENGTH(CAST(pvar_searchterm as Varchar)) > 0)
                    then
                    pvar_searchterm := '%' || pvar_searchterm || '%';
                    else
                    pvar_searchterm := null;
                    end if;
              
                    RETURN json_build_object(
                    'count'
                    ,(SELECT  
                    COUNT(*)
                    FROM  Material 
 LEFT OUTER JOIN tenant ON Material.tenantid=tenant.tenantid
LEFT OUTER JOIN Course _Course ON Material.course=_Course.Courseid
LEFT OUTER JOIN Department __Department ON Material.department=__Department.Departmentid
LEFT OUTER JOIN Stage ___Stage ON Material.stage=___Stage.Stageid
LEFT OUTER JOIN Subject ____Subject ON Material.subject=____Subject.Subjectid
LEFT OUTER JOIN Unit _____Unit ON Material.unit=_____Unit.Unitid
LEFT OUTER JOIN Chapter ______Chapter ON Material.chapter=______Chapter.Chapterid
LEFT OUTER JOIN Lesson _______Lesson ON Material.lessoninfo=_______Lesson.Lessonid

                    WHERE (lvar_tenantid is null or COALESCE(cast(Material.tenantid as varchar), '') = Any(lvar_tenantid)) AND Material.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Material.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Material.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Material.stage as VARCHAR)=pvar_stage)
AND (pvar_subject is null or pvar_subject ='0' or LENGTH(CAST(pvar_subject as Varchar))=0 or CAST(Material.subject as VARCHAR)=pvar_subject)
AND (pvar_unit is null or pvar_unit ='0' or LENGTH(CAST(pvar_unit as Varchar))=0 or CAST(Material.unit as VARCHAR)=pvar_unit)
AND (pvar_chapter is null or pvar_chapter ='0' or LENGTH(CAST(pvar_chapter as Varchar))=0 or CAST(Material.chapter as VARCHAR)=pvar_chapter)
AND (pvar_lessoninfo is null or pvar_lessoninfo ='0' or LENGTH(CAST(pvar_lessoninfo as Varchar))=0 or CAST(Material.lessoninfo as VARCHAR)=pvar_lessoninfo)
 AND ( ((pvar_searchterm is null) or CAST(_Course.coursename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Department.departmentname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Stage.leveltype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____Subject.subjectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____Unit.unitname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(______Chapter.chaptername AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_______Lesson.lessonname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.lessoncontent AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.slidescript AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.humanizedscript AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.genimage AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.audio AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.video AS VARCHAR) ilike pvar_searchterm)
))                   
                    ,'detail'
                    ,(SELECT json_agg(row_to_json(d)) FROM (
                    SELECT  
                    Material.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Material.Materialid
,Material.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Material.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Material.stage
,CAST(___Stage.leveltype AS VARCHAR) as stage_master
,Material.subject
,CAST(____Subject.subjectname AS VARCHAR) as subject_master
,Material.unit
,CAST(_____Unit.unitname AS VARCHAR) as unit_master
,Material.chapter
,CAST(______Chapter.chaptername AS VARCHAR) as chapter_master
,Material.lessoninfo
,CAST(_______Lesson.lessonname AS VARCHAR) as lessoninfo_master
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

                    WHERE (lvar_tenantid is null or COALESCE(cast(Material.tenantid as varchar), '') = Any(lvar_tenantid)) AND Material.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Material.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Material.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Material.stage as VARCHAR)=pvar_stage)
AND (pvar_subject is null or pvar_subject ='0' or LENGTH(CAST(pvar_subject as Varchar))=0 or CAST(Material.subject as VARCHAR)=pvar_subject)
AND (pvar_unit is null or pvar_unit ='0' or LENGTH(CAST(pvar_unit as Varchar))=0 or CAST(Material.unit as VARCHAR)=pvar_unit)
AND (pvar_chapter is null or pvar_chapter ='0' or LENGTH(CAST(pvar_chapter as Varchar))=0 or CAST(Material.chapter as VARCHAR)=pvar_chapter)
AND (pvar_lessoninfo is null or pvar_lessoninfo ='0' or LENGTH(CAST(pvar_lessoninfo as Varchar))=0 or CAST(Material.lessoninfo as VARCHAR)=pvar_lessoninfo)

                     AND ( ((pvar_searchterm is null) or CAST(_Course.coursename AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(__Department.departmentname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(___Stage.leveltype AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(____Subject.subjectname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_____Unit.unitname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(______Chapter.chaptername AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(_______Lesson.lessonname AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.lessoncontent AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.slidescript AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.humanizedscript AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.genimage AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.audio AS VARCHAR) ilike pvar_searchterm)
 OR ((pvar_searchterm is null) or CAST(Material.video AS VARCHAR) ilike pvar_searchterm)
) 
                    ORDER BY 
                    CASE WHEN local_sortorder_array[1] = 'asc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'course' THEN _Course.coursename::TEXT
WHEN 'department' THEN __Department.departmentname::TEXT
WHEN 'stage' THEN ___Stage.leveltype::TEXT
WHEN 'subject' THEN ____Subject.subjectname::TEXT
WHEN 'unit' THEN _____Unit.unitname::TEXT
WHEN 'chapter' THEN ______Chapter.chaptername::TEXT
WHEN 'lessoninfo' THEN _______Lesson.lessonname::TEXT
WHEN 'lessoncontent' THEN Material.lessoncontent::TEXT
WHEN 'slidescript' THEN Material.slidescript::TEXT
WHEN 'humanizedscript' THEN Material.humanizedscript::TEXT
WHEN 'genimage' THEN Material.genimage::TEXT
WHEN 'genimage' THEN Material.genimage::TEXT
WHEN 'audio' THEN Material.audio::TEXT
WHEN 'audio' THEN Material.audio::TEXT
WHEN 'video' THEN Material.video::TEXT
WHEN 'video' THEN Material.video::TEXT
		
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END ASC
,
                    CASE WHEN local_sortorder_array[1] = 'desc' THEN
                    CASE local_sortcolumn_array[1]
                      WHEN 'course' THEN _Course.coursename::TEXT
WHEN 'department' THEN __Department.departmentname::TEXT
WHEN 'stage' THEN ___Stage.leveltype::TEXT
WHEN 'subject' THEN ____Subject.subjectname::TEXT
WHEN 'unit' THEN _____Unit.unitname::TEXT
WHEN 'chapter' THEN ______Chapter.chaptername::TEXT
WHEN 'lessoninfo' THEN _______Lesson.lessonname::TEXT
WHEN 'lessoncontent' THEN Material.lessoncontent::TEXT
WHEN 'slidescript' THEN Material.slidescript::TEXT
WHEN 'humanizedscript' THEN Material.humanizedscript::TEXT
WHEN 'genimage' THEN Material.genimage::TEXT
WHEN 'genimage' THEN Material.genimage::TEXT
WHEN 'audio' THEN Material.audio::TEXT
WHEN 'audio' THEN Material.audio::TEXT
WHEN 'video' THEN Material.video::TEXT
WHEN 'video' THEN Material.video::TEXT
			
                    ELSE NULL
                    END
                    ELSE
                    NULL
                    END DESC

                    limit pvar_pagesize
                    offset pvar_pagenumber * pvar_pagesize			 	
			 	
                    ) d));
	
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

