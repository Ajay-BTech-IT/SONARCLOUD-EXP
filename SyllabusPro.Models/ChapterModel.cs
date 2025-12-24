namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:42 AM
			public class ChapterModel
			{

			 public System.Guid ?Chapterid	{ get; set; }
public System.Guid ?tenantid { get; set; }

public Guid course	{ get; set; }

public Guid department	{ get; set; }

public Guid stage	{ get; set; }

public Guid subject	{ get; set; }

public Guid unitname	{ get; set; }

[xssFilter]
public string chaptercode{ get; set; }

[xssFilter]
public string chaptername{ get; set; }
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
			

			public class ChapterModelValidator: AbstractValidator<ChapterModel>
			{
					 
					public ChapterModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Chapter", () =>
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
RuleFor(m => m.unitname)
.NotEmpty().WithMessage("Unit Name is required")
;
RuleFor(m => m.chaptercode)
.NotEmpty().WithMessage("Chapter ID is required")
.MaximumLength(128).WithMessage("The allowed length of Chapter ID is 128 characters or fewer")
;
RuleFor(m => m.chaptername)
.NotEmpty().WithMessage("Chapter Name is required")
.MaximumLength(128).WithMessage("The allowed length of Chapter Name is 128 characters or fewer")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Chapter", () =>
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
RuleFor(m => m.unitname)
.NotEmpty().WithMessage("Unit Name is required")
;
RuleFor(m => m.chaptercode)
.NotEmpty().WithMessage("Chapter ID is required")
.MaximumLength(128).WithMessage("The allowed length of Chapter ID is 128 characters or fewer")
;
RuleFor(m => m.chaptername)
.NotEmpty().WithMessage("Chapter Name is required")
.MaximumLength(128).WithMessage("The allowed length of Chapter Name is 128 characters or fewer")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
