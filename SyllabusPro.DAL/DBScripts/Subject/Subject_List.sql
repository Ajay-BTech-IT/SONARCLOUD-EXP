
			  CREATE OR REPLACE FUNCTION  "Subject_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_stage Varchar(1024)
,pvar_subjectcode Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Subjectid uuid
,course uuid,course_master Varchar,department uuid,department_master Varchar,stage uuid,stage_master Varchar,subjectcode Varchar,subjectname Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:29:18 AM*/
			  		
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
				Subject.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Subject.Subjectid
,Subject.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Subject.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Subject.stage
,CAST(___Stage.leveltype AS VARCHAR) as stage_master
,Subject.subjectcode
,Subject.subjectname

				
				,Subject.createduser,Subject.createddate,Subject.modifieduser,Subject.modifieddate
				FROM  Subject 
 LEFT OUTER JOIN tenant ON Subject.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Subject.course=_Course.Courseid
INNER JOIN Department __Department ON Subject.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Subject.stage=___Stage.Stageid

				WHERE (lvar_tenantid is null or COALESCE(cast(Subject.tenantid as varchar), '') = Any(lvar_tenantid)) AND Subject.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Subject.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Subject.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Subject.stage as VARCHAR)=pvar_stage)
AND (pvar_subjectcode is null or pvar_subjectcode ='0' or LENGTH(CAST(pvar_subjectcode as Varchar))=0 or CAST(Subject.subjectcode as VARCHAR)=pvar_subjectcode)

				 ORDER BY Subject.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

