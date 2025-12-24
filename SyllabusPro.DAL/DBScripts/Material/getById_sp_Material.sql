 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Material"
			  (
				  pvar_Materialid Varchar
			  )
			  RETURNS TABLE(
                course uuid
,department uuid
,stage uuid
,subject uuid
,unit uuid
,chapter uuid
,lessoninfo uuid
,lessoncontent Varchar
,slidescript Varchar
,humanizedscript Varchar
,genimage Varchar
,audio Varchar
,video Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Materialid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM*/
               
              RETURN QUERY
			  SELECT 
				 Material.course
,Material.department
,Material.stage
,Material.subject
,Material.unit
,Material.chapter
,Material.lessoninfo
,Material.lessoncontent
,Material.slidescript
,Material.humanizedscript
,Material.genimage
,Material.audio
,Material.video

				 ,Material.createduser,Material.createddate,Material.modifieduser,Material.modifieddate
				 ,Material.tenantid
                 ,Material.Materialid
                    
			  FROM Material
			  WHERE CAST(Material.Materialid AS Varchar)=pvar_Materialid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

