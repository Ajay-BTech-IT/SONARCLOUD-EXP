CREATE TABLE IF NOT EXISTS Unit
(
Unitid uuid  PRIMARY KEY
,tenantid uuid NULL
,course uuid REFERENCES Course(Courseid) NOT NULL
,department uuid REFERENCES Department(Departmentid) NOT NULL
,stage uuid REFERENCES Stage(Stageid) NOT NULL
,subject uuid REFERENCES Subject(Subjectid) NOT NULL
,unitcode Varchar(128) NOT NULL
,unitname Varchar(128) NOT NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


