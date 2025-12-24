
			  CREATE OR REPLACE FUNCTION  "Chapter_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_stage Varchar(1024)
,pvar_subject Varchar(1024)
,pvar_unitname Varchar(1024)
,pvar_chaptercode Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Chapterid uuid
,course uuid,course_master Varchar,department uuid,department_master Varchar,stage uuid,stage_master Varchar,subject uuid,subject_master Varchar,unitname uuid,unitname_master Varchar,chaptercode Varchar,chaptername Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:42 AM*/
			  		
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
				Chapter.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Chapter.Chapterid
,Chapter.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Chapter.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Chapter.stage
,CAST(___Stage.leveltype AS VARCHAR) as stage_master
,Chapter.subject
,CAST(____Subject.subjectname AS VARCHAR) as subject_master
,Chapter.unitname
,CAST(_____Unit.unitname AS VARCHAR) as unitname_master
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

				WHERE (lvar_tenantid is null or COALESCE(cast(Chapter.tenantid as varchar), '') = Any(lvar_tenantid)) AND Chapter.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Chapter.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Chapter.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Chapter.stage as VARCHAR)=pvar_stage)
AND (pvar_subject is null or pvar_subject ='0' or LENGTH(CAST(pvar_subject as Varchar))=0 or CAST(Chapter.subject as VARCHAR)=pvar_subject)
AND (pvar_unitname is null or pvar_unitname ='0' or LENGTH(CAST(pvar_unitname as Varchar))=0 or CAST(Chapter.unitname as VARCHAR)=pvar_unitname)
AND (pvar_chaptercode is null or pvar_chaptercode ='0' or LENGTH(CAST(pvar_chaptercode as Varchar))=0 or CAST(Chapter.chaptercode as VARCHAR)=pvar_chaptercode)

				 ORDER BY Chapter.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

