namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM
			public class LessonModel
			{

			 public System.Guid ?Lessonid	{ get; set; }
public System.Guid ?tenantid { get; set; }

public Guid course	{ get; set; }

public Guid department	{ get; set; }

public Guid stage	{ get; set; }

public Guid subject	{ get; set; }

public Guid unit	{ get; set; }

public Guid chapter	{ get; set; }

[xssFilter]
public string lessoncode{ get; set; }

[xssFilter]
public string lessonname{ get; set; }

[xssFilter]
public string lessoncontent{ get; set; }
public System.Guid ?createduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?createddate	{ get; set; }
public System.Guid ?modifieduser	{ get; set; }
[DataType(DataType.Date)]
[ModelBinder(BinderType = typeof(DateTimeModelBinder))]
[DisplayFormat(DataFormatString="{0:dd/MM/yyyy}", ApplyFormatInEditMode=true)]
public System.DateTime ?modifieddate	{ get; set; }
public bool isdeleted	{ get; set; }
[xssFilter]
                        [Required(ErrorMessage = "craftmyapp_actionmethodname is required,please pass current action name")]
                        public String craftmyapp_actionmethodname{ get; set; }



			}
			

			public class LessonModelValidator: AbstractValidator<LessonModel>
			{
					 
					public LessonModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Lesson", () =>
                                    {
                                        {RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.department)
.NotEmpty().WithMessage("Department is required")
;
RuleFor(m => m.stage)
.NotEmpty().WithMessage("Stage is required")
;
RuleFor(m => m.subject)
.NotEmpty().WithMessage("Subject is required")
;
RuleFor(m => m.unit)
.NotEmpty().WithMessage("Unit is required")
;
RuleFor(m => m.chapter)
.NotEmpty().WithMessage("Chapter is required")
;
RuleFor(m => m.lessoncode)
.NotEmpty().WithMessage("Lesson ID is required")
.MaximumLength(128).WithMessage("The allowed length of Lesson ID is 128 characters or fewer")
;
RuleFor(m => m.lessonname)
.NotEmpty().WithMessage("Lesson Name is required")
.MaximumLength(128).WithMessage("The allowed length of Lesson Name is 128 characters or fewer")
;
RuleFor(m => m.lessoncontent)
.NotEmpty().WithMessage("Lesson Content is required")
.MaximumLength(5000).WithMessage("The allowed length of Lesson Content is 5000 characters or fewer")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Lesson", () =>
                                    {
                                        {RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.department)
.NotEmpty().WithMessage("Department is required")
;
RuleFor(m => m.stage)
.NotEmpty().WithMessage("Stage is required")
;
RuleFor(m => m.subject)
.NotEmpty().WithMessage("Subject is required")
;
RuleFor(m => m.unit)
.NotEmpty().WithMessage("Unit is required")
;
RuleFor(m => m.chapter)
.NotEmpty().WithMessage("Chapter is required")
;
RuleFor(m => m.lessoncode)
.NotEmpty().WithMessage("Lesson ID is required")
.MaximumLength(128).WithMessage("The allowed length of Lesson ID is 128 characters or fewer")
;
RuleFor(m => m.lessonname)
.NotEmpty().WithMessage("Lesson Name is required")
.MaximumLength(128).WithMessage("The allowed length of Lesson Name is 128 characters or fewer")
;
RuleFor(m => m.lessoncontent)
.NotEmpty().WithMessage("Lesson Content is required")
.MaximumLength(5000).WithMessage("The allowed length of Lesson Content is 5000 characters or fewer")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
