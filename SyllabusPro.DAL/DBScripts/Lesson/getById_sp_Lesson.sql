 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Lesson"
			  (
				  pvar_Lessonid Varchar
			  )
			  RETURNS TABLE(
                course uuid
,department uuid
,stage uuid
,subject uuid
,unit uuid
,chapter uuid
,lessoncode Varchar
,lessonname Varchar
,lessoncontent Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Lessonid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM*/
               
              RETURN QUERY
			  SELECT 
				 Lesson.course
,Lesson.department
,Lesson.stage
,Lesson.subject
,Lesson.unit
,Lesson.chapter
,Lesson.lessoncode
,Lesson.lessonname
,Lesson.lessoncontent

				 ,Lesson.createduser,Lesson.createddate,Lesson.modifieduser,Lesson.modifieddate
				 ,Lesson.tenantid
                 ,Lesson.Lessonid
                    
			  FROM Lesson
			  WHERE CAST(Lesson.Lessonid AS Varchar)=pvar_Lessonid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

