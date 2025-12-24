
			  CREATE OR REPLACE FUNCTION  "Add_Department"
			  (
				  pvar_Departmentid uuid
,pvar_tenantid uuid
,
pvar_course  uuid
,
pvar_departmentcode Varchar(128)
,
pvar_departmentname Varchar(128)
,
pvar_departmenthead Varchar(129)
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:47:05 AM*/
		

			  
                                                                                    if pvar_Departmentid is null then
                                                                                    pvar_Departmentid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  
			  IF "Check_Authorization"(pvar_createduser, 'Department', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Department where upper(Department.departmentcode::varchar) = upper(pvar_departmentcode::varchar) and Department.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Department Code Already Exists.';

																END IF;
IF EXISTS (SELECT * from Department where upper(Department.departmentname::varchar) = upper(pvar_departmentname::varchar) and Department.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Department Name Already Exists.';

																END IF;
IF EXISTS (SELECT * from Department where upper(Department.departmenthead::varchar) = upper(pvar_departmenthead::varchar) and Department.tenantid=pvar_tenantid)
																THEN

																pvar_returnMessage := pvar_returnMessage||'Department Head Already Exists.';

																END IF;

                
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Department(
				 course
,departmentcode
,departmentname
,departmenthead

				 ,createduser
				 ,Departmentid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_course
,pvar_departmentcode
,pvar_departmentname
,pvar_departmenthead

				 ,pvar_createduser
				 ,pvar_Departmentid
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
																,'Add_Department'
																,'Authorization Failed Add_Department'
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
						,'Add_Department'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Department - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

