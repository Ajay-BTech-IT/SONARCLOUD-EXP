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
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:40 AM
				public class LessonController : BaseController
				{
				    public LessonController(IHttpContextAccessor httpContextAccessor,IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration,IWebHostEnvironment hostingEnvironment)
				    {
					     _configuration = configuration;
					     _logger = loggerFactory.CreateLogger<LessonController>();
					     _connectionSettings = connectionSettings;
					     objLessonDAL = new LessonDAL(_connectionSettings.Value.ConnectionString);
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
				private LessonDAL objLessonDAL;
                private External_System_DAL obj_External_System_DAL;
				private IOptions<ConnectionSettings> _connectionSettings;
				private ILogger _logger;
				private IConfiguration _configuration;
				private IWebHostEnvironment hostingEnv;
                private ExternalSystemUtility objExternalSystemUtitlity;
                private string pvar_tenantid="|";
                private string pvar_usersid="";

			    
            [HttpPost()]
            [ActionName("Add_Lesson")]
            public virtual IActionResult Add_Lesson([FromBody]LessonModel model)
            { 
              string message = "";
                
                access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Add_Lesson";
            try{

            if (ModelState.IsValid)
            {

            	LessonModelValidator validator = new LessonModelValidator();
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

		       
                                 

                                
            		                
                                     message = objLessonDAL.Add_Lesson(model);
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

            	_logger.LogError("LessonModel - Add_Lesson , Validation Error :" + message);
            	message = ("Validation Error : " + message);
            }






            }catch(Exception ex){
               message=ex.Message;
               _logger.LogError(ex,"An exception occurred in - Add_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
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
			  [ActionName("getById_Lesson")]
			  public virtual LessonModel getById_Lesson(string Lessonid,string loginUserID="")
			  { 
				    LessonModel objLesson = new LessonModel();
					try
					{
						  objLesson = objLessonDAL.getById_Lesson(Lessonid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
            
					}
					return objLesson;

			  }
			  [HttpPost()]
			  [ActionName("Update_Lesson")]
			  public virtual IActionResult Update_Lesson([FromBody]LessonModel model)
			  { 
				    string message = "";
                   access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Update_Lesson";

					try{

					if (ModelState.IsValid)
					{

						LessonModelValidator validator = new LessonModelValidator();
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

		       
                                 
		       
                                	
							    message = objLessonDAL.Update_Lesson(model);	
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

						_logger.LogError("LessonModel - Update_Lesson, Validation Error :" + message);
					
						//return BadRequest("Validation Error : " + message);
					}






					}catch(Exception ex){
                        
						message=ex.Message;
					    _logger.LogError(ex,"An exception occurred in - Update_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
           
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
            public virtual string Remove_Lesson(string Lessonid,string loginUserID="")
			{
					string message ="";
                    access_logsdetailsModel obj_access_logsdetailsModel = new access_logsdetailsModel();
                   obj_access_logsdetailsModel.action_method_name="Remove_Lesson";

					try{
						
						  var authHeader = HttpContext.Request.Headers["Authorization"][0];
	                        if (authHeader.StartsWith("Bearer "))
	                        {
		                        
		                      
		                      
		                      var token = authHeader.Substring("Bearer ".Length);
		                         
		                        String[] userdetails=obj_External_System_DAL.get_users_by_token(token);
		                        loginUserID=userdetails[0].ToString();
                                obj_access_logsdetailsModel.access_logsid=new Guid(userdetails[1].ToString());
		       
                                 
                        	 message = objLessonDAL.Remove_Lesson(Lessonid,loginUserID);
						    }
	                        else{
		                        message = "Invalid Token";
		                       
	                        }
					 

					}catch(Exception ex){
						message=ex.Message;
                         _logger.LogError(ex,"An exception occurred in - Remove_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                         
					}
                    if(obj_access_logsdetailsModel.access_logsid !=null)
                    {
                         obj_access_logsdetailsModel.api_response=message.Replace("\"",""); 
                         obj_External_System_DAL.create_access_logs_details(obj_access_logsdetailsModel);
                    }
                 
					return message;

			}
[HttpGet()]
			
			[ActionName("Lesson_List")]
			public virtual System.Data.DataTable Lesson_List(string tenantid
,string course=""
,string department=""
,string stage=""
,string subject=""
,string unit=""
,string chapter=""
,string lessoncode=""
)
			{
					 
				  	DataTable dtLesson = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtLesson = objLessonDAL.Lesson_List( tenantid
, course
, department
, stage
, subject
, unit
, chapter
, lessoncode
);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - Lesson_List, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
                       
					}
					return dtLesson;

			   }
			   
[HttpGet()]
			
			[ActionName("get_all_Lesson")]
			public virtual System.Data.DataTable get_all_Lesson(string tenantid,string loginUserID="")
			{
					 
				  	DataTable dtLesson = new DataTable();
					try
					{
                        tenantid=pvar_tenantid;
						dtLesson = objLessonDAL.get_all_Lesson(tenantid);
					}
					catch (Exception ex)
					{
                        _logger.LogError(ex,"An exception occurred in - get_all_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
					   
					}
					return dtLesson;

			   }
[HttpGet()]
			  [ActionName("getById_allinfo_Lesson")]
			  public virtual System.Data.DataTable getById_allinfo_Lesson(string Lessonid)
			  { 
				    DataTable dtLesson = new DataTable();
					try
					{
						  dtLesson = objLessonDAL.getById_allinfo_Lesson(Lessonid);
					}
					catch (Exception ex)
					{
                         _logger.LogError(ex,"An exception occurred in - getById_allinfo_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
   
					}
					return dtLesson;

			  }
[HttpGet()]
							[ActionName("lookup_Lesson_course")]
							public virtual System.Data.DataTable lookup_Lesson_course(String tenantid,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_course(tenantid);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_course, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}
[HttpGet()]
							[ActionName("lookup_Lesson_department")]
							public virtual System.Data.DataTable lookup_Lesson_department(String tenantid,String course,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_department(tenantid,course);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_department, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}
[HttpGet()]
							[ActionName("lookup_Lesson_stage")]
							public virtual System.Data.DataTable lookup_Lesson_stage(String tenantid,String course,String department,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_stage(tenantid,course,department);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}
[HttpGet()]
							[ActionName("lookup_Lesson_subject")]
							public virtual System.Data.DataTable lookup_Lesson_subject(String tenantid,String course,String department,String stage,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_subject(tenantid,course,department,stage);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_subject, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}
[HttpGet()]
							[ActionName("lookup_Lesson_unit")]
							public virtual System.Data.DataTable lookup_Lesson_unit(String tenantid,String course,String department,String stage,String subject,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_unit(tenantid,course,department,stage,subject);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_unit, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}
[HttpGet()]
							[ActionName("lookup_Lesson_chapter")]
							public virtual System.Data.DataTable lookup_Lesson_chapter(String tenantid,String course,String department,String stage,String subject,String unit,string loginUserID="")
							{
									DataTable dtLesson = new DataTable();
									try
									{   
                                        tenantid=pvar_tenantid;
                                        
										dtLesson = objLessonDAL.lookup_Lesson_chapter(tenantid,course,department,stage,subject,unit);
									}
									catch (Exception ex)
									{
										 _logger.LogError(ex,"An exception occurred in - lookup_Lesson_chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
             
									}
									return dtLesson;
							}






				}


			}
