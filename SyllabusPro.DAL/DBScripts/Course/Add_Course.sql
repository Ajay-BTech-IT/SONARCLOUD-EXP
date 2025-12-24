
			  CREATE OR REPLACE FUNCTION  "Add_Course"
			  (
				  pvar_Courseid uuid
,pvar_tenantid uuid
,
pvar_coursecode Varchar(128)
,
pvar_coursename Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:46:57 AM*/
		

			  
                                                                                    if pvar_Courseid is null then
                                                                                    pvar_Courseid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Course', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Course where upper(Course.coursecode::varchar) = upper(pvar_coursecode::varchar) and Course.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Course Code Already Exists.';

																END IF;
IF EXISTS (SELECT * from Course where upper(Course.coursename::varchar) = upper(pvar_coursename::varchar) and Course.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Course Name Already Exists.';

																END IF;

                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Course(
				 coursecode
,coursename

				 ,createduser
				 ,Courseid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_coursecode
,pvar_coursename

				 ,pvar_createduser
				 ,pvar_Courseid
				 ,pvar_tenantid
                   
			  );
			   
               

			  


			  
					 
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
																,'Add_Course'
																,'Authorization Failed Add_Course'
																,pvar_createduser
																);
																pvar_returnMessage := '401.1';
																
																END IF;
			  /*EXCEPTION WHEN OTHERS THEN
			 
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
						,'Store Proc Exception'
						,NOW()
						,'16'
						,'Add_Course'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Course - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

