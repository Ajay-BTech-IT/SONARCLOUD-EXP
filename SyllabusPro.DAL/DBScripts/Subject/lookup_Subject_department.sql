
								CREATE OR REPLACE FUNCTION  "lookup_Subject_department"
								(
                                pvar_tenantid Varchar=null
,pvar_course Varchar(50)=null

                                
                                )
								RETURNS TABLE("Departmentid" Varchar
,departmentname Varchar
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
								CAST(Department.Departmentid AS Varchar) as Departmentid,CAST(Department.departmentname AS Varchar) as departmentname
								FROM Department
								 WHERE COALESCE(cast(Department.tenantid as varchar),'') = Any(lvar_tenantid) AND Department.isdeleted=false
AND (pvar_course IS NOT NULL AND CAST( Department.course AS Varchar) = pvar_course)

 ORDER BY Department.departmentname ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

