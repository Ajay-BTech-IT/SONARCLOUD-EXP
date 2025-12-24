
			  CREATE OR REPLACE FUNCTION  "Update_Chapter"
			  (
				  pvar_Chapterid uuid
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
pvar_unitname  uuid
,
pvar_chaptercode Varchar(128)
,
pvar_chaptername Varchar(128)

				  ,pvar_modifieduser  uuid  
				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:42 AM*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Chapter', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN

                    INSERT INTO Chapter_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Chapter
 WHERE Chapterid= pvar_Chapterid;

                    
                    UPDATE Chapter SET
                    course=pvar_course
,department=pvar_department
,stage=pvar_stage
,subject=pvar_subject
,unitname=pvar_unitname
,chaptercode=pvar_chaptercode
,chaptername=pvar_chaptername

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Chapterid=pvar_Chapterid;

                    

                    


					
							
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
																,'Update_Chapter'
																,'Authorization Failed Update_Chapter'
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
						,'Update_Chapter'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Chapter - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

