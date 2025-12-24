 
			  
			  CREATE OR REPLACE FUNCTION  "get_all_Chapter"
              (
			  pvar_tenantid Varchar=null
              )
			 RETURNS TABLE(
                course uuid
,department uuid
,stage uuid
,subject uuid
,unitname uuid
,chaptercode Varchar
,chaptername Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,"Chapterid" uuid
                 
               )
               AS $BODY$
                declare lvar_tenantid varchar[];
                declare lstr_usersid varchar;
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

				 Chapter.course
,Chapter.department
,Chapter.stage
,Chapter.subject
,Chapter.unitname
,Chapter.chaptercode
,Chapter.chaptername

				 ,Chapter.createduser,Chapter.createddate,Chapter.modifieduser,Chapter.modifieddate
				,Chapter.tenantid 
                ,Chapter.Chapterid
				 
			  FROM Chapter
			  WHERE
               (lvar_tenantid is null or COALESCE(cast(Chapter.tenantid as varchar),'') = Any(lvar_tenantid))
                 
			   AND Chapter.isdeleted=false
			  ;
			 

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

