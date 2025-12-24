
								CREATE OR REPLACE FUNCTION  "lookup_Material_lessoninfo"
								(
                                pvar_tenantid Varchar=null
,pvar_course Varchar(50)=null
,pvar_department Varchar(50)=null
,pvar_stage Varchar(50)=null
,pvar_subject Varchar(50)=null
,pvar_unit Varchar(50)=null
,pvar_chapter Varchar(50)=null

                                
                                )
								RETURNS TABLE("Lessonid" Varchar
,lessonname Varchar
,lessoncontent Varchar
) 
						 		AS $BODY$
                                declare lvar_tenantid varchar[];declare lstr_usersid varchar;
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:31 AM*/
							    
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
								CAST(Lesson.Lessonid AS Varchar) as Lessonid,CAST(Lesson.lessonname AS Varchar) as lessonname,CAST(Lesson.lessoncontent AS Varchar) as lessoncontent
								FROM Lesson
								 WHERE COALESCE(cast(Lesson.tenantid as varchar),'') = Any(lvar_tenantid) AND Lesson.isdeleted=false
AND (pvar_course IS NOT NULL AND CAST( Lesson.course AS Varchar) = pvar_course)
AND (pvar_department IS NOT NULL AND CAST( Lesson.department AS Varchar) = pvar_department)
AND (pvar_stage IS NOT NULL AND CAST( Lesson.stage AS Varchar) = pvar_stage)
AND (pvar_subject IS NOT NULL AND CAST( Lesson.subject AS Varchar) = pvar_subject)
AND (pvar_unit IS NOT NULL AND CAST( Lesson.unit AS Varchar) = pvar_unit)
AND (pvar_chapter IS NOT NULL AND CAST( Lesson.chapter AS Varchar) = pvar_chapter)

 ORDER BY Lesson.lessonname ASC
                                ;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

