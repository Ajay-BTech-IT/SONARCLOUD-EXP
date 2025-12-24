
			  CREATE OR REPLACE FUNCTION  "Add_Lesson"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM*/
		

			  
                                                                                    if pvar_Lessonid is null then
                                                                                    pvar_Lessonid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Lesson', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Lesson(
				 course
,department
,stage
,subject
,unit
,chapter
,lessoncode
,lessonname
,lessoncontent

				 ,createduser
				 ,Lessonid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_course
,pvar_department
,pvar_stage
,pvar_subject
,pvar_unit
,pvar_chapter
,pvar_lessoncode
,pvar_lessonname
,pvar_lessoncontent

				 ,pvar_createduser
				 ,pvar_Lessonid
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
																,'Add_Lesson'
																,'Authorization Failed Add_Lesson'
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
						,'Add_Lesson'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Lesson - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

