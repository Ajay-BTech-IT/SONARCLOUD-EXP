
			  CREATE OR REPLACE FUNCTION  "Update_Stage"
			  (
				  pvar_Stageid uuid
,pvar_tenantid uuid
,
pvar_levelid Varchar(256)
,
pvar_course  uuid
,
pvar_department  uuid
,
pvar_leveltype  Varchar(1024)

				  ,pvar_modifieduser  uuid  
				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);
              BEGIN

			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:45 AM*/
			  IF "Check_Authorization"(pvar_modifieduser, 'Stage', 'edit') THEN


			  pvar_returnMessage:='';

			  if EXISTS (SELECT * from Stage where upper(Stage.levelid) = upper(pvar_levelid) and Stage.tenantid=pvar_tenantid  and Stage.Stageid <> pvar_Stageid)
																THEN

																  pvar_returnMessage := pvar_returnMessage||'Level ID Already Exists.';

																END IF;

               IF(pvar_leveltype is not null AND pvar_leveltype!='0' AND LENGTH(pvar_leveltype)>0)
                                                            THEN                        
                                                                 if(CAST((SELECT Count(T1.T1) 
                                                                FROM regexp_split_to_table(pvar_leveltype, ',') AS T1
                                                                    INNER JOIN regexp_split_to_table((Select  fielddesc 
                                                                from lookups  where fieldname='leveltype'
                                                                and entityname='Stage' LIMIT 1), ',') AS T2 on T1.T1 = T2.T2) AS int) <> CAST((SELECT Count(T1.T1)
                                                                FROM regexp_split_to_table(pvar_leveltype, ',')  AS T1) AS int))
                                                                THEN
                                                                        pvar_returnMessage := pvar_returnMessage || 'leveltype value is invalid';


                                                                END IF;
                                                            END IF;
 
			  IF(pvar_returnMessage='')
			  THEN

                    INSERT INTO Stage_history
SELECT *,NOW(),pvar_modifieduser::uuid,'Modified' FROM Stage
 WHERE Stageid= pvar_Stageid;

                    
                    UPDATE Stage SET
                    levelid=pvar_levelid
,course=pvar_course
,department=pvar_department
,leveltype=pvar_leveltype

                    
                    ,modifieduser=pvar_modifieduser,modifieddate=NOW()
                    WHERE Stageid=pvar_Stageid;

                    

                    


					
							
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
																,'Update_Stage'
																,'Authorization Failed Update_Stage'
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
						,'Update_Stage'
						,'update failed'
						);
                        pvar_returnMessage := 'Update_Stage - update failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

