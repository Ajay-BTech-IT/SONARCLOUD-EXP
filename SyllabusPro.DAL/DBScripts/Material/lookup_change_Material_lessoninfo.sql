
								CREATE OR REPLACE FUNCTION  "lookup_change_Material_lessoninfo"(
								pvar_Lessonid Varchar(50)=null
                                )
								RETURNS TABLE("Lessonid" Varchar
,lessonname Varchar
,lessoncontent Varchar
) 
						 		AS $BODY$
								BEGIN
								/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:31 AM*/
										
                                RETURN QUERY
								SELECT  
									CAST(Lesson.Lessonid AS Varchar) as Lessonid
,CAST(Lesson.lessonname AS Varchar) as lessonname
,CAST(Lesson.lessoncontent AS Varchar) as lessoncontent

								FROM Lesson
							   WHERE (CAST(Lesson.Lessonid AS VARCHAR) = pvar_Lessonid)
;
								
											
								END
                                $BODY$
                                LANGUAGE plpgsql;

