
			  CREATE OR REPLACE FUNCTION  "Add_Subject"
			  (
				  pvar_Subjectid uuid
,pvar_tenantid uuid
,
pvar_course  uuid
,
pvar_department  uuid
,
pvar_stage  uuid
,
pvar_subjectcode Varchar(128)
,
pvar_subjectname Varchar(128)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:29:18 AM*/
		

			  
                                                                                    if pvar_Subjectid is null then
                                                                                    pvar_Subjectid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Subject', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Subject(
				 course
,department
,stage
,subjectcode
,subjectname

				 ,createduser
				 ,Subjectid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_course
,pvar_department
,pvar_stage
,pvar_subjectcode
,pvar_subjectname

				 ,pvar_createduser
				 ,pvar_Subjectid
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
																,'Add_Subject'
																,'Authorization Failed Add_Subject'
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
						,'Add_Subject'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Subject - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

