
			  CREATE OR REPLACE FUNCTION  "Unit_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_stage Varchar(1024)
,pvar_subject Varchar(1024)
,pvar_unitcode Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Unitid uuid
,course uuid,course_master Varchar,department uuid,department_master Varchar,stage uuid,stage_master Varchar,subject uuid,subject_master Varchar,unitcode Varchar,unitname Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:41:33 AM*/
			  		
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
				Unit.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Unit.Unitid
,Unit.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Unit.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Unit.stage
,CAST(___Stage.leveltype AS VARCHAR) as stage_master
,Unit.subject
,CAST(____Subject.subjectname AS VARCHAR) as subject_master
,Unit.unitcode
,Unit.unitname

				
				,Unit.createduser,Unit.createddate,Unit.modifieduser,Unit.modifieddate
				FROM  Unit 
 LEFT OUTER JOIN tenant ON Unit.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Unit.course=_Course.Courseid
INNER JOIN Department __Department ON Unit.department=__Department.Departmentid
INNER JOIN Stage ___Stage ON Unit.stage=___Stage.Stageid
INNER JOIN Subject ____Subject ON Unit.subject=____Subject.Subjectid

				WHERE (lvar_tenantid is null or COALESCE(cast(Unit.tenantid as varchar), '') = Any(lvar_tenantid)) AND Unit.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Unit.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Unit.department as VARCHAR)=pvar_department)
AND (pvar_stage is null or pvar_stage ='0' or LENGTH(CAST(pvar_stage as Varchar))=0 or CAST(Unit.stage as VARCHAR)=pvar_stage)
AND (pvar_subject is null or pvar_subject ='0' or LENGTH(CAST(pvar_subject as Varchar))=0 or CAST(Unit.subject as VARCHAR)=pvar_subject)
AND (pvar_unitcode is null or pvar_unitcode ='0' or LENGTH(CAST(pvar_unitcode as Varchar))=0 or CAST(Unit.unitcode as VARCHAR)=pvar_unitcode)

				 ORDER BY Unit.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

