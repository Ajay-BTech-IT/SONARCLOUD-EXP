CREATE TABLE IF NOT EXISTS Material
(
Materialid uuid  PRIMARY KEY
,tenantid uuid NULL
,course uuid REFERENCES Course(Courseid) NULL
,department uuid REFERENCES Department(Departmentid) NULL
,stage uuid REFERENCES Stage(Stageid) NULL
,subject uuid REFERENCES Subject(Subjectid) NULL
,unit uuid REFERENCES Unit(Unitid) NULL
,chapter uuid REFERENCES Chapter(Chapterid) NULL
,lessoninfo uuid REFERENCES Lesson(Lessonid) NULL
,lessoncontent Varchar(5000) NULL
,slidescript Varchar(10000) NOT NULL
,humanizedscript Varchar(15000) NOT NULL
,genimage Varchar(4000) NOT NULL
,audio Varchar(4000) NOT NULL
,video Varchar(4000) NOT NULL

,createduser uuid NOT NULL
,createddate  Timestamp(3) NOT NULL DEFAULT NOW()
,modifieduser uuid
,modifieddate Timestamp(3)
,isdeleted Boolean DEFAULT false
)


