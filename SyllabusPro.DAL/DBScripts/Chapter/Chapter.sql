CREATE TABLE IF NOT EXISTS Chapter
(
Chapterid uuid  PRIMARY KEY
,tenantid uuid NULL
,course uuid REFERENCES Course(Courseid) NOT NULL
,department uuid REFERENCES Department(Departmentid) NOT NULL
,stage uuid REFERENCES Stage(Stageid) NOT NULL
,subject uuid REFERENCES Subject(Subjectid) NOT NULL
,unitname uuid REFERENCES Unit(Unitid) NOT NULL
,chaptercode Varchar(128) NOT NULL
,chaptername Varchar(128) NOT NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


