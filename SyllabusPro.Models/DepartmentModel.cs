namespace SyllabusPro.Models{
			using System;
			using System.ComponentModel.DataAnnotations;
			using Microsoft.AspNetCore.Mvc;
			using System.Collections.Generic;
			using FluentValidation;
			using System.Linq;
			//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:47:05 AM
			public class DepartmentModel
			{

			 public System.Guid ?Departmentid	{ get; set; }
public System.Guid ?tenantid { get; set; }

public Guid course	{ get; set; }

[xssFilter]
public string departmentcode{ get; set; }

[xssFilter]
public string departmentname{ get; set; }

[xssFilter]
public string departmenthead{ get; set; }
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
			

			public class DepartmentModelValidator: AbstractValidator<DepartmentModel>
			{
					 
					public DepartmentModelValidator()
					{

						 When(model => model.craftmyapp_actionmethodname == "Add_Department", () =>
                                    {
                                        {RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.departmentcode)
.NotEmpty().WithMessage("Department Code is required")
.MaximumLength(128).WithMessage("The allowed length of Department Code is 128 characters or fewer")
;
RuleFor(m => m.departmentname)
.NotEmpty().WithMessage("Department Name is required")
.MaximumLength(128).WithMessage("The allowed length of Department Name is 128 characters or fewer")
;
RuleFor(m => m.departmenthead)
.NotEmpty().WithMessage("Department Head is required")
.MaximumLength(129).WithMessage("The allowed length of Department Head is 129 characters or fewer")
;
}

                                    });
When(model => model.craftmyapp_actionmethodname == "Update_Department", () =>
                                    {
                                        {RuleFor(m => m.course)
.NotEmpty().WithMessage("Course is required")
;
RuleFor(m => m.departmentcode)
.NotEmpty().WithMessage("Department Code is required")
.MaximumLength(128).WithMessage("The allowed length of Department Code is 128 characters or fewer")
;
RuleFor(m => m.departmentname)
.NotEmpty().WithMessage("Department Name is required")
.MaximumLength(128).WithMessage("The allowed length of Department Name is 128 characters or fewer")
;
RuleFor(m => m.departmenthead)
.NotEmpty().WithMessage("Department Head is required")
.MaximumLength(129).WithMessage("The allowed length of Department Head is 129 characters or fewer")
;
}

                                    });

						 
						
					}

			}

                

                

                
 

                

                

			}
