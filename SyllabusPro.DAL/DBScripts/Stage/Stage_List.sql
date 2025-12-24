
			  CREATE OR REPLACE FUNCTION  "Stage_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
,pvar_department Varchar(1024)
,pvar_leveltype Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Stageid uuid
,levelid Varchar,course uuid,course_master Varchar,department uuid,department_master Varchar,leveltype Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:45 AM*/
			  		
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
				Stage.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Stage.Stageid
,Stage.levelid
,Stage.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Stage.department
,CAST(__Department.departmentname AS VARCHAR) as department_master
,Stage.leveltype

				
				,Stage.createduser,Stage.createddate,Stage.modifieduser,Stage.modifieddate
				FROM  Stage 
 LEFT OUTER JOIN tenant ON Stage.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Stage.course=_Course.Courseid
INNER JOIN Department __Department ON Stage.department=__Department.Departmentid

				WHERE (lvar_tenantid is null or COALESCE(cast(Stage.tenantid as varchar), '') = Any(lvar_tenantid)) AND Stage.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Stage.course as VARCHAR)=pvar_course)
AND (pvar_department is null or pvar_department ='0' or LENGTH(CAST(pvar_department as Varchar))=0 or CAST(Stage.department as VARCHAR)=pvar_department)
AND (pvar_leveltype is null or pvar_leveltype ='0' or LENGTH(CAST(pvar_leveltype as Varchar))=0 or CAST(Stage.leveltype as VARCHAR)=pvar_leveltype)

				 ORDER BY Stage.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

