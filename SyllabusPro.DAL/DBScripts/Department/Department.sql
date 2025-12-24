CREATE TABLE IF NOT EXISTS Department
(
Departmentid uuid  PRIMARY KEY
,tenantid uuid NULL
,course uuid REFERENCES Course(Courseid) NOT NULL
,departmentcode Varchar(128) NOT NULL
,departmentname Varchar(128) NOT NULL
,departmenthead Varchar(129) NOT NULL
,UNIQUE(tenantid,departmentcode,departmentname,departmenthead)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


