namespace Admin.Controllers
			{
				using System;
				using System.Data;
				using System.Linq;
				using Microsoft.AspNetCore.Mvc;
				using Newtonsoft.Json;
				using System.Net.Http;
				using System.Net.Http.Formatting;
				using System.Threading.Tasks;
				using System.Net.Http.Headers;
				using Microsoft.Extensions.Options;
				using Microsoft.AspNetCore.Http;
				using System.Collections.Generic;
				using System.IO;
				using Microsoft.AspNetCore.Hosting;
				using System.Net;
				using FluentValidation.Results;
				using SyllabusPro.Models;
				using Microsoft.AspNetCore.Mvc.Infrastructure;
				using Microsoft.AspNetCore.HttpOverrides;
                using Microsoft.Extensions.Configuration;
                using Microsoft.Extensions.Logging;
                using System.Threading;
	            using System.Globalization;
                using System.Text.Json;
using Microsoft.AspNetCore.Authorization;

                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:31:41 AM
				
                
                
                
                
				public class LessonController : BaseController
				{	 
					private IWebHostEnvironment hostingEnv;
					private IOptions<ApiSettings> _balSettings;
                    private IOptions<MailSettings> _mailSettings;
					private string  url = "";
					private string  baseUrl = "";
                    private string  adminUrl = "";
                    private string  clientUrl = "";
                    private string  accesskey = "";
					private IHttpContextAccessor _accessor;
                    public IConfiguration Configuration { get; }
                    private readonly ILogger<LessonController> _logger;
                    
                    
                    
					public LessonController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<LessonController> logger):base( configuration)
					{
                        _logger = logger;
						this.hostingEnv = env;
						_balSettings = ApiSettings;
                        _mailSettings = MailSettings;
						url = _balSettings.Value.apiURL;
						baseUrl = _balSettings.Value.baseURL;
                        adminUrl = _balSettings.Value.adminURL;
                        clientUrl = _balSettings.Value.clientURL;
                        accesskey = _balSettings.Value.accesskey;
 
						_accessor = accessor;
                        Configuration = configuration;
                        
					}
						 
 
                     public virtual IActionResult audit()
			         {
					        return View();
			         }
	

					
			  public virtual IActionResult Add_Lesson()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Lesson(LessonModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Lessonid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Lesson";
					if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
								else
								return "Session Expired";
					
					
			 	 
					 if (ModelState.IsValid)
					 {
							 LessonModelValidator validator = new LessonModelValidator();
							 ValidationResult results = validator.Validate(model);
							 if (!results.IsValid)
							 {
								 var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
								 strReturnMessage = errorCollection.ToString();
								 foreach (var failure in results.Errors)
								 {
									ModelState.AddModelError(failure.PropertyName, failure.ErrorMessage);
								 }
							 }
							 else
							 {
								 model.Lessonid =Guid.NewGuid();
								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Lesson/Add_Lesson", model);
                                    
								 
							 }
					 }
					 else
					 {
							   var errorMessages = ModelState.Where(entry => entry.Value.Errors.Any()).SelectMany(entry => entry.Value.Errors.Select(error => $"{entry.Key}: {error.ErrorMessage}"));
                               var errorCollection = string.Join(" | ", errorMessages);
                               strReturnMessage = errorCollection;
					 }
			 }
			 catch (Exception ex)
			 {
                 
                 _logger.LogError(ex,"An exception occurred in - Lesson / Add_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
				 strReturnMessage = ex.Message;
			 }
		     ViewData["message"] = strReturnMessage;
			 if(strReturnMessage.Replace("\"", "").Contains("201.1")){
				 TempData["message"] = "Success";
				 
                 
				return "Success";
			 }else{
				  if(strReturnMessage=="401.1")
				  	 	 strReturnMessage = "Authorization Failed";

				  return strReturnMessage;
			 }
 
		   }

				
			  public virtual async Task<IActionResult> Update_Lesson(string Lessonid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
                            DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
                            DataView dv = new DataView(SyllabusProrole_JSON);
                            dv.RowFilter = "controllername='Lesson' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjLesson = await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/getById_Lesson?Lessonid="+Lessonid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
                                if(jsonObjLesson.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<LessonModel>(jsonObjLesson);


                
                                     
                                    return View("Add_Lesson", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Lesson / Update_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Lesson(LessonModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Lessonid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Lesson";
							
							
							if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
					else
					return "Session Expired";
							

                            
							if (ModelState.IsValid)
							{
									LessonModelValidator validator = new LessonModelValidator();
									ValidationResult results = validator.Validate(model);
									if (!results.IsValid)
									{
										var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage.Replace("{propertyName}",e.PropertyName)));
										strReturnMessage = errorCollection.ToString();
										foreach (var failure in results.Errors)
										{
											ModelState.AddModelError(failure.PropertyName, failure.ErrorMessage);
										}
									}
									else
									{
                                        
										
                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Lesson/Update_Lesson", model);
 									}
							}
							else
							{
									var errorMessages = ModelState.Where(entry => entry.Value.Errors.Any()).SelectMany(entry => entry.Value.Errors.Select(error => $"{entry.Key}: {error.ErrorMessage}"));
                               var errorCollection = string.Join(" | ", errorMessages);
                               strReturnMessage = errorCollection;
							}
					}
					catch (Exception ex)
					{
                      _logger.LogError(ex,"An exception occurred in - Lesson / Update_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
						strReturnMessage = ex.Message;
					}
					ViewData["message"] = strReturnMessage;
					    if(strReturnMessage.Replace("\"", "")=="201.1"){
							TempData["message"] = "Success";
							
							return "Success";
						}else{
							if(strReturnMessage=="401.1")
									strReturnMessage = "Authorization Failed";

							return strReturnMessage;
						}
		
				}
public virtual async Task<IActionResult> Remove_Lesson(string Lessonid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/Remove_Lesson?Lessonid="+Lessonid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
						 if(message.Replace("\"","")=="201.1")
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Lesson / Remove_Lesson, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
					DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
						 DataView dv = new DataView(SyllabusProrole_JSON);
						 dv.RowFilter = "controllername='Lesson' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Lesson()
                                        {
                                            return View();
                                        }

			public virtual IActionResult Lesson_List()
			{
				return View();
			}
				
			[HttpGet()]
			public virtual async Task<string> get_Lesson_List(string tenantid
,string course
,string department
,string stage
,string subject
,string unit
,string chapter
,string lessoncode
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/Lesson_List?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&subject="+subject+"&unit="+unit+"&chapter="+chapter+"&lessoncode="+lessoncode+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID")
);
			}
			  
											[HttpGet()]
											public virtual async Task<string> get_all_Course(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Course/get_all_Course?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Department(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Department/get_all_Department?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Stage(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/get_all_Stage?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Subject(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Subject/get_all_Subject?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Unit(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Unit/get_all_Unit?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											 
											[HttpGet()]
											public virtual async Task<string> get_all_Chapter(string tenantid)
											{
											 
											return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/get_all_Chapter?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
											}
											

				
			  public virtual async Task<string> getById_allinfo_Lesson(string Lessonid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/getById_allinfo_Lesson?Lessonid="+Lessonid);
					 
			  }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_course(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_course?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_department(String tenantid,String course)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_department?tenantid="+tenantid+"&course="+course+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_stage(String tenantid,String course,String department)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_stage?tenantid="+tenantid+"&course="+course+"&department="+department+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_subject(String tenantid,String course,String department,String stage)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_subject?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_unit(String tenantid,String course,String department,String stage,String subject)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_unit?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&subject="+subject+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Lesson_chapter(String tenantid,String course,String department,String stage,String subject,String unit)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Lesson/lookup_Lesson_chapter?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&subject="+subject+"&unit="+unit+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }






                    
                     
                        

				}


			}
