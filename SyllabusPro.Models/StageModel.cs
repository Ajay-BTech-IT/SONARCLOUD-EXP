namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:46 AM
			public class StageModel
			{

			 public System.Guid ?Stageid	{ get; set; }
public System.Guid ?tenantid { get; set; }

[xssFilter]
public string levelid{ get; set; }

public Guid course	{ get; set; }

public Guid department	{ get; set; }

[xssFilter]
public string leveltype{ get; set; }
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
			

			public class StageModelValidator: AbstractValidator<StageModel>
			{
					 
					public StageModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Stage", () =>
                                    {
                                        {RuleFor(m => m.levelid)
.MaximumLength(256).WithMessage("The allowed length of Level ID is 256 characters or fewer")
;
RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.department)
.NotEmpty().WithMessage("Department is required")
;
RuleFor(m => m.leveltype)
.NotEmpty().WithMessage("Level Type is required")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Stage", () =>
                                    {
                                        {RuleFor(m => m.levelid)
.MaximumLength(256).WithMessage("The allowed length of Level ID is 256 characters or fewer")
;
RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.department)
.NotEmpty().WithMessage("Department is required")
;
RuleFor(m => m.leveltype)
.NotEmpty().WithMessage("Level Type is required")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
