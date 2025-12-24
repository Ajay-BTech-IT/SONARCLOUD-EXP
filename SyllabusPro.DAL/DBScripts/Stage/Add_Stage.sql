
			  CREATE OR REPLACE FUNCTION  "Add_Stage"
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
 
				  ,pvar_createduser  uuid 

				  ,OUT pvar_returnMessage Varchar(4000)
			  )
			  RETURNS Varchar(4000) 
              AS $BODY$  
              DECLARE lv_viewactionroles Varchar(128);lvar_curday_levelid Varchar(10);lvar_val_levelid int;
              BEGIN

				/*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:45 AM*/
		

			  
                                                                                    if pvar_Stageid is null then
                                                                                    pvar_Stageid:=gen_random_uuid();
                                                                                    end if;	
                                                                                    
			  

                                        select COALESCE(max(RIGHT(Stage.levelid,3)),'0') INTO lvar_val_levelid from
                                        Stage where (Stage.levelid) NOT LIKE '%/%';
                                        lvar_val_levelid:=lvar_val_levelid + 1;
                                        pvar_levelid:= (cast(to_char(lvar_val_levelid,'fm000') as Varchar(3)));

			  IF "Check_Authorization"(pvar_createduser, 'Stage', 'create') THEN
			  pvar_returnMessage:='';
			  IF EXISTS (SELECT * from Stage where upper(Stage.levelid::varchar) = upper(pvar_levelid::varchar) and Stage.tenantid=pvar_tenantid)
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
  
			  if(pvar_returnMessage='')
			  THEN

			  

			  INSERT INTO Stage(
				 levelid
,course
,department
,leveltype

				 ,createduser
				 ,Stageid
				 ,tenantid
                
			  )
			  VALUES (
 				 pvar_levelid
,pvar_course
,pvar_department
,pvar_leveltype

				 ,pvar_createduser
				 ,pvar_Stageid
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
																,'Add_Stage'
																,'Authorization Failed Add_Stage'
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
						,'Add_Stage'
						,'insert failed'
						);
                        pvar_returnMessage := 'Add_Stage - Insert failed';*/
			  	
			  END
              $BODY$
              LANGUAGE plpgsql;

