 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Unit"
			  (
				  pvar_Unitid Varchar
			  )
			  RETURNS TABLE(
                course uuid
,department uuid
,stage uuid
,subject uuid
,unitcode Varchar
,unitname Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Unitid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:41:33 AM*/
               
              RETURN QUERY
			  SELECT 
				 Unit.course
,Unit.department
,Unit.stage
,Unit.subject
,Unit.unitcode
,Unit.unitname

				 ,Unit.createduser,Unit.createddate,Unit.modifieduser,Unit.modifieddate
				 ,Unit.tenantid
                 ,Unit.Unitid
                    
			  FROM Unit
			  WHERE CAST(Unit.Unitid AS Varchar)=pvar_Unitid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

