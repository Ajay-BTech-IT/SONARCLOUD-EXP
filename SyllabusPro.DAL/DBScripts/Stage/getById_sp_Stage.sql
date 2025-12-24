 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Stage"
			  (
				  pvar_Stageid Varchar
			  )
			  RETURNS TABLE(
                levelid Varchar
,course uuid
,department uuid
,leveltype Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Stageid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:45 AM*/
               
              RETURN QUERY
			  SELECT 
				 Stage.levelid
,Stage.course
,Stage.department
,Stage.leveltype

				 ,Stage.createduser,Stage.createddate,Stage.modifieduser,Stage.modifieddate
				 ,Stage.tenantid
                 ,Stage.Stageid
                    
			  FROM Stage
			  WHERE CAST(Stage.Stageid AS Varchar)=pvar_Stageid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

