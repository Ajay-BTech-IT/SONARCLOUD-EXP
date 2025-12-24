CREATE TABLE IF NOT EXISTS Course
(
Courseid uuid  PRIMARY KEY
,tenantid uuid NULL
,coursecode Varchar(128) NOT NULL
,coursename Varchar(128) NOT NULL
,UNIQUE(tenantid,coursecode,coursename)

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


