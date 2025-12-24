
			  CREATE OR REPLACE FUNCTION  "Add_Material"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM*/
		

			  
                                                                                    if pvar_Materialid is null then
                                                                                    pvar_Materialid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Material', 'create') THEN
			  pvar_returnMessage:='';
			  
                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Material(
				 course
,department
,stage
,subject
,unit
,chapter
,lessoninfo
,lessoncontent
,slidescript
,humanizedscript
,genimage
,audio
,video

				 ,createduser
				 ,Materialid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_course
,pvar_department
,pvar_stage
,pvar_subject
,pvar_unit
,pvar_chapter
,pvar_lessoninfo
,pvar_lessoncontent
,pvar_slidescript
,pvar_humanizedscript
,pvar_genimage
,pvar_audio
,pvar_video

				 ,pvar_createduser
				 ,pvar_Materialid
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
																,'Add_Material'
																,'Authorization Failed Add_Material'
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
						,'Add_Material'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Material - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

