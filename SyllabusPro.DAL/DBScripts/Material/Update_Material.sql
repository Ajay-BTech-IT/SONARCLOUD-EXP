
			  CREATE OR REPLACE FUNCTION  "Update_Material"
			  (
				  pvar_Materialid uuid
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
pvar_lessoninfo  uuid
,
pvar_lessoncontent Varchar(5000)
,
pvar_slidescript Varchar(10000)
,
pvar_humanizedscript Varchar(15000)
,
pvar_genimage Varchar(256)
,
pvar_audio Varchar(256)
,
pvar_video Varchar(256)

				  ,pvar_modifieduser  uuid  

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Material', 'edit') THEN


			  pvar_returnMessage:='';

			  
                
			  IF(pvar_returnMessage='')
			  THEN

                    INSERT INTO Material_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Material
 WHERE Materialid= pvar_Materialid;

                    
                    UPDATE Material SET
                    course=pvar_course
,department=pvar_department
,stage=pvar_stage
,subject=pvar_subject
,unit=pvar_unit
,chapter=pvar_chapter
,lessoninfo=pvar_lessoninfo
,lessoncontent=pvar_lessoncontent
,slidescript=pvar_slidescript
,humanizedscript=pvar_humanizedscript
,genimage=pvar_genimage
,audio=pvar_audio
,video=pvar_video

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Materialid=pvar_Materialid;

                    

                    


					
							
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
																,'Update_Material'
																,'Authorization Failed Update_Material'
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
						,'Update_Material'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Material - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

