namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:29:18 AM
			public class SubjectModel
			{

			 public System.Guid ?Subjectid	{ get; set; }
public System.Guid ?tenantid { get; set; }

public Guid course	{ get; set; }

public Guid department	{ get; set; }

public Guid stage	{ get; set; }

[xssFilter]
public string subjectcode{ get; set; }

[xssFilter]
public string subjectname{ get; set; }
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
			

			public class SubjectModelValidator: AbstractValidator<SubjectModel>
			{
					 
					public SubjectModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Subject", () =>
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
RuleFor(m => m.subjectcode)
.NotEmpty().WithMessage("Subject ID is required")
.MaximumLength(128).WithMessage("The allowed length of Subject ID is 128 characters or fewer")
;
RuleFor(m => m.subjectname)
.NotEmpty().WithMessage("Subject Name is required")
.MaximumLength(128).WithMessage("The allowed length of Subject Name is 128 characters or fewer")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Subject", () =>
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
RuleFor(m => m.subjectcode)
.NotEmpty().WithMessage("Subject ID is required")
.MaximumLength(128).WithMessage("The allowed length of Subject ID is 128 characters or fewer")
;
RuleFor(m => m.subjectname)
.NotEmpty().WithMessage("Subject Name is required")
.MaximumLength(128).WithMessage("The allowed length of Subject Name is 128 characters or fewer")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
