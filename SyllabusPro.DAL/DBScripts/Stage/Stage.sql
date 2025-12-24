CREATE TABLE IF NOT EXISTS Stage
(
Stageid uuid  PRIMARY KEY
,tenantid uuid NULL
,levelid Varchar(128) DEFAULT '999' NOT NULL
,course uuid REFERENCES Course(Courseid) NOT NULL
,department uuid REFERENCES Department(Departmentid) NOT NULL
,leveltype Varchar(1080) NOT NULL
,UNIQUE(tenantid,levelid)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


