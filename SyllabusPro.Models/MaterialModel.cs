namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:32 AM
			public class MaterialModel
			{

			 public System.Guid ?Materialid	{ get; set; }
public System.Guid ?tenantid { get; set; }

public Guid? course	{ get; set; }

public Guid? department	{ get; set; }

public Guid? stage	{ get; set; }

public Guid? subject	{ get; set; }

public Guid? unit	{ get; set; }

public Guid? chapter	{ get; set; }

public Guid? lessoninfo	{ get; set; }

[xssFilter]
public string? lessoncontent{ get; set; }

[xssFilter]

public string? projectId { get; set; }
public string slidescript{ get; set; }

[xssFilter]
public string humanizedscript{ get; set; }

[xssFilter]
public string genimage{ get; set; }

[xssFilter]
public string audio{ get; set; }

[xssFilter]
public string video{ get; set; }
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
			

			public class MaterialModelValidator: AbstractValidator<MaterialModel>
			{
					 
					public MaterialModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Material", () =>
                                    {
                                        {







RuleFor(m => m.slidescript)
.NotEmpty().WithMessage("Slide Script is required")
.MaximumLength(10000).WithMessage("The allowed length of Slide Script is 10000 characters or fewer")
;
RuleFor(m => m.humanizedscript)
.NotEmpty().WithMessage("Humanized Script is required")
.MaximumLength(15000).WithMessage("The allowed length of Humanized Script is 15000 characters or fewer")
;
RuleFor(m => m.genimage)
;
RuleFor(m => m.audio)
;
RuleFor(m => m.video)
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Material", () =>
                                    {
                                        {







RuleFor(m => m.slidescript)
.NotEmpty().WithMessage("Slide Script is required")
.MaximumLength(10000).WithMessage("The allowed length of Slide Script is 10000 characters or fewer")
;
RuleFor(m => m.humanizedscript)
.NotEmpty().WithMessage("Humanized Script is required")
.MaximumLength(15000).WithMessage("The allowed length of Humanized Script is 15000 characters or fewer")
;
RuleFor(m => m.genimage)
;
RuleFor(m => m.audio)
;
RuleFor(m => m.video)
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
