
			  CREATE OR REPLACE FUNCTION  "Update_Lesson"
			  (
				  pvar_Lessonid uuid
,pvar_tenantid uuid
,
pvar_course  uuid
,
pvar_department  uuid
,
pvar_stage  uuid
,
pvar_subject  uuid
,
pvar_unit  uuid
,
pvar_chapter  uuid
,
pvar_lessoncode Varchar(128)
,
pvar_lessonname Varchar(128)
,
pvar_lessoncontent Varchar(5000)

				  ,pvar_modifieduser  uuid  
				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Lesson', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN

                    INSERT INTO Lesson_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Lesson
 WHERE Lessonid= pvar_Lessonid;

                    
                    UPDATE Lesson SET
                    course=pvar_course
,department=pvar_department
,stage=pvar_stage
,subject=pvar_subject
,unit=pvar_unit
,chapter=pvar_chapter
,lessoncode=pvar_lessoncode
,lessonname=pvar_lessonname
,lessoncontent=pvar_lessoncontent

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Lessonid=pvar_Lessonid;

                    

                    


					
							
					pvar_returnMessage := '201.1';
			
			  END IF;

			  
																ELSE
																

															
																INSERT INTO system_logging
																(
																Log_code
																,system_logging_guid
																,log_application
																,log_date
																,log_level
																,log_logger
																,log_message
																,log_user_name
																)
																VALUES
																('401.1'
																,gen_random_uuid()
																,'Store Proc Authorization Check'
																,NOW()
																,'Critical'
																,'Update_Lesson'
																,'Authorization Failed Update_Lesson'
																,pvar_modifieduser
																);
																pvar_returnMessage = '401.1';
																
																END IF;

			  			 /* EXCEPTION WHEN OTHERS THEN
			 
						INSERT INTO system_logging
						(
						Log_code
						,system_logging_guid
						,log_application
						,log_date
						,log_level
						,log_logger
						,log_message
						)
						VALUES
						('16'
						,gen_random_uuid()
						,'Postgre Function Exception'
						,NOW()
						,'16'
						,'Update_Lesson'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Lesson - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

