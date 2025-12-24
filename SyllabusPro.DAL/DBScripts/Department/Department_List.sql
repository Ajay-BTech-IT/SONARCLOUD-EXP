
			  CREATE OR REPLACE FUNCTION  "Department_List"
              (pvar_tenantid Varchar
,pvar_course Varchar(1024)
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Departmentid uuid
,course uuid,course_master Varchar,departmentcode Varchar,departmentname Varchar,departmenthead Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:47:05 AM*/
			  		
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
				Department.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Department.Departmentid
,Department.course
,CAST(_Course.coursename AS VARCHAR) as course_master
,Department.departmentcode
,Department.departmentname
,Department.departmenthead

				
				,Department.createduser,Department.createddate,Department.modifieduser,Department.modifieddate
				FROM  Department 
 LEFT OUTER JOIN tenant ON Department.tenantid=tenant.tenantid
INNER JOIN Course _Course ON Department.course=_Course.Courseid

				WHERE (lvar_tenantid is null or COALESCE(cast(Department.tenantid as varchar), '') = Any(lvar_tenantid)) AND Department.isdeleted=false
AND (pvar_course is null or pvar_course ='0' or LENGTH(CAST(pvar_course as Varchar))=0 or CAST(Department.course as VARCHAR)=pvar_course)

				 ORDER BY Department.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

