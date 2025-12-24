
			  CREATE OR REPLACE FUNCTION  "Update_Course"
			  (
				  pvar_Courseid uuid
,pvar_tenantid uuid
,
pvar_coursecode Varchar(128)
,
pvar_coursename Varchar(128)

				  ,pvar_modifieduser  uuid  
				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:46:57 AM*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Course', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Course where upper(Course.coursecode) = upper(pvar_coursecode) and Course.tenantid=pvar_tenantid  and Course.Courseid <> pvar_Courseid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Course Code Already Exists.';

																END IF;
if EXISTS (SELECT * from Course where upper(Course.coursename) = upper(pvar_coursename) and Course.tenantid=pvar_tenantid  and Course.Courseid <> pvar_Courseid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Course Name Already Exists.';

																END IF;

                
			  IF(pvar_returnMessage='')
			  THEN

                    INSERT INTO Course_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Course
 WHERE Courseid= pvar_Courseid;

                    
                    UPDATE Course SET
                    coursecode=pvar_coursecode
,coursename=pvar_coursename

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Courseid=pvar_Courseid;

                    

                    


					
							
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
																,'Update_Course'
																,'Authorization Failed Update_Course'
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
						,'Update_Course'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Course - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

