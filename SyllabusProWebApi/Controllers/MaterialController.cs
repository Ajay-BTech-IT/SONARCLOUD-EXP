namespace SyllabusProWebApi.Controllers
			{
				using System;
				using System.Data;
				using System.Linq;
                using Newtonsoft.Json.Linq;
				using Microsoft.AspNetCore.Mvc;
				using System.Collections.Generic;
				using Microsoft.Extensions.Options;
				using Microsoft.Extensions.Logging;
				using Microsoft.AspNetCore.Authorization;
				using Microsoft.Extensions.Configuration;
				using System.IdentityModel.Tokens.Jwt;
				using System.Security.Claims;
				using System.Text;
				using Microsoft.IdentityModel.Tokens;
				using SyllabusPro.Models;
				using SyllabusPro.DAL;
				using FluentValidation.Results;

				using Microsoft.AspNetCore.Hosting;
				using System.IO;
				using System.Net.Http.Headers;
                using Microsoft.AspNetCore.Http;
                using Newtonsoft.Json;
				[Route("api/[controller]/[action]")]
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/28/2025 4:55:33 AM
				public class MaterialController : BaseController
				{
				    public MaterialController(IHttpContextAccessor httpContextAccessor,IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration,IWebHostEnvironment hostingEnvironment)
				    {
					     _configuration = configuration;
					     _logger = loggerFactory.CreateLogger<MaterialController>();
					     _connectionSettings = connectionSettings;
					     objMaterialDAL = new MaterialDAL(_connectionSettings.Value.ConnectionString);
                         obj_External_System_DAL =new External_System_DAL(_connectionSettings.Value.ConnectionString);
                         objExternalSystemUtitlity = new ExternalSystemUtility(_connectionSettings, _configuration);
					     hostingEnv = hostingEnvironment;

                            var authHeader = httpContextAccessor.HttpContext.Request.Headers["Authorization"].ToString();

                            if (authHeader.StartsWith("Bearer "))
                            {
                                   var token = authHeader.Substring("Bearer ".Length);
                                   string usersid = obj_External_System_DAL.get_users_info_by_token(token);
                                   string tenantid = string.IsNullOrEmpty(httpContextAccessor.HttpContext.Request.Query["tenantid"]) ? Guid.Empty.ToString(): httpContextAccessor.HttpContext.Request.Query["tenantid"].ToString();
                                   pvar_tenantid = usersid + "|" + tenantid;//usersid+tenantid
                                   pvar_usersid=usersid;

                            }
				    }
				private MaterialDAL objMaterialDAL;
                private External_System_DAL obj_External_System_DAL;
				private IOptions<ConnectionSettings> _connectionSettings;
				private ILogger _logger;
				private IConfiguration _configuration;
				private IWebHostEnvironment hostingEnv;
                private ExternalSystemUtility objExternalSystemUtitlity;
                private string pvar_tenantid="|";
                private string pvar_usersid="";

			    
            [HttpPost()]
            [ActionName("Add_Material")]
            public virtual IActionResult Add_Material([FromBody]MaterialModel model)
            { 
              string message = "";
                
                access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Add_Material";
            try{

            if (ModelState.IsValid)
            {

            	MaterialModelValidator validator = new MaterialModelValidator();
            	ValidationResult results = validator.Validate(model);
            	if (!results.IsValid)
            	{
            		var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
             		message = ("Validation Error : " + errorCollection);


            	}else{

                                   var authHeader = HttpContext.Request.Headers["Authorization"][0];
                                if (authHeader.StartsWith("Bearer "))
                                {
                                     
		                      
                                var token = authHeader.Substring("Bearer ".Length);
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
                                model.createduser=new Guid(userdetails[0].ToString());
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());

		       
                                 

                                
            		                
                                     message = objMaterialDAL.Add_Material(model);
                               }
                                else{
                                  message = "Invalid Token";
                                 }

            	}


            }
            else
            {
            	var errorCollection = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
            	message = errorCollection.ToString();

            	_logger.LogError("MaterialModel - Add_Material , Validation Error :" + message);
            	message = ("Validation Error : " + message);
            }






            }catch(Exception ex){
               message=ex.Message;
               _logger.LogError(ex,"An exception occurred in - Add_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
            }
            if(obj_access_logsdetailsModel.access_logsid !=null)
            {
                 obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                 obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
            }

            if(message.Replace("\"","").Contains("201.1"))
                    return Ok(message);
                    else if(message.Replace("\"","")=="401.1")
                    return Unauthorized(message);
                    else
                    return BadRequest(message);


             }
[HttpGet()]
			  [ActionName("getById_Material")]
			  public virtual MaterialModel getById_Material(string Materialid,string loginUserID="")
			  { 
				    MaterialModel objMaterial = new MaterialModel();
					try
					{
						  objMaterial = objMaterialDAL.getById_Material(Materialid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
            
					}
					return objMaterial;

			  }
			  [HttpPost()]
			  [ActionName("Update_Material")]
			  public virtual IActionResult Update_Material([FromBody]MaterialModel model)
			  { 
				    string message = "";
                   access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Update_Material";

					try{

					if (ModelState.IsValid)
					{

						MaterialModelValidator validator = new MaterialModelValidator();
						ValidationResult results = validator.Validate(model);
						if (!results.IsValid)
						{
							var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
							message = errorCollection.ToString();
							//return BadRequest("Validation Error : " + message);

						}else{
                            var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                       
                                 
		                      
                                var token = authHeader.Substring("Bearer ".Length);
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
                                model.modifieduser=new Guid(userdetails[0].ToString());
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());

		       
                                 
		       
                                	
							    message = objMaterialDAL.Update_Material(model);	
                            }
                            else{
                                message = "Invalid Token";
                                 
                            }
							
						}


					}
					else
					{
						var errorCollection = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
						message = errorCollection.ToString();

						_logger.LogError("MaterialModel - Update_Material, Validation Error :" + message);
					
						//return BadRequest("Validation Error : " + message);
					}






					}catch(Exception ex){
                        
						message=ex.Message;
					    _logger.LogError(ex,"An exception occurred in - Update_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
           
					}

                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                            obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                            obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }

					if(message.Replace("\"","")=="201.1")
					return Ok(message);
					else if(message.Replace("\"","")=="401.1")
					return Unauthorized(message);
					else
					return BadRequest(message);

					


			   }
[HttpGet()]
            public virtual string Remove_Material(string Materialid,string loginUserID="")
			{
					string message ="";
                    access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Remove_Material";

					try{
						
						  var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                        
		                      
		                      
		                      var token = authHeader.Substring("Bearer ".Length);
		                         
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
		                        loginUserID=userdetails[0].ToString();
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());
		       
                                 
                        	 message = objMaterialDAL.Remove_Material(Materialid,loginUserID);
						    }
	                        else{
		                        message = "Invalid Token";
		                       
	                        }
					 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - Remove_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                         obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                         obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }
                 
					return message;

			}
[HttpGet()]
			
			[ActionName("Material_List")]
			public virtual JObject Material_List(string tenantid
,string course=""
,string department=""
,string stage=""
,string subject=""
,string unit=""
,string chapter=""
,string lessoninfo=""
,string loginUserID="",int? pagesize=100 , int? pagenumber=0,string searchterm="",string  sort_fields = "")
			{
					 
				  	JObject jsonMaterial = null;
					try
					{
                        tenantid=pvar_tenantid;
						jsonMaterial = objMaterialDAL.Material_List( tenantid
, course
, department
, stage
, subject
, unit
, chapter
, lessoninfo
,pagesize,pagenumber,searchterm,sort_fields);
					}
					catch (Exception ex)
					{
                             _logger.LogError(ex,"An exception occurred in - Material_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                        
					}
					return jsonMaterial;

			   }
			   
[HttpGet()]
			
			[ActionName("get_all_Material")]
			public virtual System.Data.DataTable get_all_Material(string tenantid,string searchterm="",string pagesize = "50", string pagenumber = "1",string loginUserID="")
			{
					  int? pageSize = null; 
                     if (!string.IsNullOrEmpty(pagesize))
                     {                 
                     pageSize = int.Parse(pagesize);
                     }
                     int? pageNumber = null;
                     if (!string.IsNullOrEmpty(pagenumber))
                     {
 
                     pageNumber = int.Parse(pagenumber);
                     pageNumber--;//0 based index for page numbers
                     }
				  	DataTable dtMaterial = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtMaterial = objMaterialDAL.get_all_Material(tenantid,searchterm,pageSize,pageNumber);
					}
					catch (Exception ex)
					{
                          _logger.LogError(ex,"An exception occurred in - get_all_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
					    
					}
					return dtMaterial;

			   }
[HttpGet()]
			  [ActionName("getById_allinfo_Material")]
			  public virtual System.Data.DataTable getById_allinfo_Material(string Materialid)
			  { 
				    DataTable dtMaterial = new DataTable();
					try
					{
						  dtMaterial = objMaterialDAL.getById_allinfo_Material(Materialid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_allinfo_Material, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
   
					}
					return dtMaterial;

			  }
[HttpGet()]
							[ActionName("lookup_Material_course")]
							public virtual System.Data.DataTable lookup_Material_course(String tenantid,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_course(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_course, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_department")]
							public virtual System.Data.DataTable lookup_Material_department(String tenantid,String course,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_department(tenantid,course);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_department, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_stage")]
							public virtual System.Data.DataTable lookup_Material_stage(String tenantid,String course,String department,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_stage(tenantid,course,department);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_subject")]
							public virtual System.Data.DataTable lookup_Material_subject(String tenantid,String course,String department,String stage,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_subject(tenantid,course,department,stage);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_subject, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_unit")]
							public virtual System.Data.DataTable lookup_Material_unit(String tenantid,String course,String department,String stage,String subject,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_unit(tenantid,course,department,stage,subject);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_unit, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_chapter")]
							public virtual System.Data.DataTable lookup_Material_chapter(String tenantid,String course,String department,String stage,String subject,String unit,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_chapter(tenantid,course,department,stage,subject,unit);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}
[HttpGet()]
							[ActionName("lookup_Material_lessoninfo")]
							public virtual System.Data.DataTable lookup_Material_lessoninfo(String tenantid,String course,String department,String stage,String subject,String unit,String chapter,string loginUserID="")
							{
									DataTable dtMaterial = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtMaterial = objMaterialDAL.lookup_Material_lessoninfo(tenantid,course,department,stage,subject,unit,chapter);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Material_lessoninfo, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtMaterial;
							}

[HttpGet()]
							[ActionName("lookup_change_Material_lessoninfo")]
							public virtual System.Data.DataTable lookup_change_Material_lessoninfo(string Lessonid,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{
										dtLesson = objMaterialDAL.lookup_change_Material_lessoninfo(Lessonid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_change_Material_lessoninfo, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}





				}


			}
