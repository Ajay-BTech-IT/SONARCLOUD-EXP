 
			  
			  CREATE OR REPLACE FUNCTION  "getById_sp_Subject"
			  (
				  pvar_Subjectid Varchar
			  )
			  RETURNS TABLE(
                course uuid
,department uuid
,stage uuid
,subjectcode Varchar
,subjectname Varchar
,createduser uuid
,createddate Timestamp(5)
,modifieduser uuid
,modifieddate Timestamp(5)
,tenantid uuid

                ,Subjectid uuid
                
            )
            AS $BODY$
            BEGIN
			  /*This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:29:18 AM*/
               
              RETURN QUERY
			  SELECT 
				 Subject.course
,Subject.department
,Subject.stage
,Subject.subjectcode
,Subject.subjectname

				 ,Subject.createduser,Subject.createddate,Subject.modifieduser,Subject.modifieddate
				 ,Subject.tenantid
                 ,Subject.Subjectid
                    
			  FROM Subject
			  WHERE CAST(Subject.Subjectid AS Varchar)=pvar_Subjectid
                       ;

					 	
			  END
              $BODY$
              LANGUAGE plpgsql;

