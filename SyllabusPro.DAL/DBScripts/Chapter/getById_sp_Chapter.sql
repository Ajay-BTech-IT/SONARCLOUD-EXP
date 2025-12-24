 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Chapter"
			  (
				  pvar_Chapterid Varchar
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

                ,Chapterid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:42 AM*/
               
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
			  WHERE CAST(Chapter.Chapterid AS Varchar)=pvar_Chapterid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

