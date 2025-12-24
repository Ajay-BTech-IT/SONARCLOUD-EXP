
			  CREATE OR REPLACE FUNCTION  "Course_List"
              (pvar_tenantid Varchar
)
			  RETURNS TABLE(tenantid uuid
,_tenantName Varchar(128)
,Courseid uuid
,coursecode Varchar,coursename Varchar,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
)
			  AS $BODY$
              declare lvar_tenantid varchar[];declare lstr_usersid varchar;
              
			  BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:46:57 AM*/
			  		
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
				Course.tenantid
,CAST(tenant.firstname ||' '|| COALESCE(cast(tenant.lastname as varchar),'') AS VARCHAR) as _tenantName
,Course.Courseid
,Course.coursecode
,Course.coursename

				
				,Course.createduser,Course.createddate,Course.modifieduser,Course.modifieddate
				FROM  Course 
 LEFT OUTER JOIN tenant ON Course.tenantid=tenant.tenantid

				WHERE (lvar_tenantid is null or COALESCE(cast(Course.tenantid as varchar), '') = Any(lvar_tenantid)) AND Course.isdeleted=false

				 ORDER BY Course.createddate DESC;
			  
					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

