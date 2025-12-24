CREATE TABLE IF NOT EXISTS Lesson
(
Lessonid uuid  PRIMARY KEY
,tenantid uuid NULL
,course uuid REFERENCES Course(Courseid) NOT NULL
,department uuid REFERENCES Department(Departmentid) NOT NULL
,stage uuid REFERENCES Stage(Stageid) NOT NULL
,subject uuid REFERENCES Subject(Subjectid) NOT NULL
,unit uuid REFERENCES Unit(Unitid) NOT NULL
,chapter uuid REFERENCES Chapter(Chapterid) NOT NULL
,lessoncode Varchar(128) NOT NULL
,lessonname Varchar(128) NOT NULL
,lessoncontent Varchar(5000) NOT NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


