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

                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 10:30:43 AM
				
                
                
                
                
				public class ChapterController : BaseController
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
                    private readonly ILogger<ChapterController> _logger;
                    
                    
                    
					public ChapterController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<ChapterController> logger):base( configuration)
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
	

					
			  public virtual IActionResult Add_Chapter()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Chapter(ChapterModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Chapterid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Chapter";
					if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
								else
								return "Session Expired";
					
					
			 	 
					 if (ModelState.IsValid)
					 {
							 ChapterModelValidator validator = new ChapterModelValidator();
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
								 model.Chapterid =Guid.NewGuid();
								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Chapter/Add_Chapter", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - Chapter / Add_Chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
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

				
			  public virtual async Task<IActionResult> Update_Chapter(string Chapterid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
                            DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
                            DataView dv = new DataView(SyllabusProrole_JSON);
                            dv.RowFilter = "controllername='Chapter' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjChapter = await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/getById_Chapter?Chapterid="+Chapterid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
                                if(jsonObjChapter.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<ChapterModel>(jsonObjChapter);


                
                                     
                                    return View("Add_Chapter", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Chapter / Update_Chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Chapter(ChapterModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Chapterid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Chapter";
							
							
							if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
					else
					return "Session Expired";
							

                            
							if (ModelState.IsValid)
							{
									ChapterModelValidator validator = new ChapterModelValidator();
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
                                        
										
                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Chapter/Update_Chapter", model);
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
                      _logger.LogError(ex,"An exception occurred in - Chapter / Update_Chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_Chapter(string Chapterid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/Remove_Chapter?Chapterid="+Chapterid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
						 if(message.Replace("\"","")=="201.1")
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Chapter / Remove_Chapter, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
					DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
						 DataView dv = new DataView(SyllabusProrole_JSON);
						 dv.RowFilter = "controllername='Chapter' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Chapter()
                                        {
                                            return View();
                                        }

			public virtual IActionResult Chapter_List()
			{
				return View();
			}
				
			[HttpGet()]
			public virtual async Task<string> get_Chapter_List(string tenantid
,string course
,string department
,string stage
,string subject
,string unitname
,string chaptercode
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/Chapter_List?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&subject="+subject+"&unitname="+unitname+"&chaptercode="+chaptercode+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID")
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
											

				
			  public virtual async Task<string> getById_allinfo_Chapter(string Chapterid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/getById_allinfo_Chapter?Chapterid="+Chapterid);
					 
			  }
[HttpGet()]
			    public virtual async Task<string> lookup_Chapter_course(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/lookup_Chapter_course?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Chapter_department(String tenantid,String course)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/lookup_Chapter_department?tenantid="+tenantid+"&course="+course+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Chapter_stage(String tenantid,String course,String department)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/lookup_Chapter_stage?tenantid="+tenantid+"&course="+course+"&department="+department+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Chapter_subject(String tenantid,String course,String department,String stage)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/lookup_Chapter_subject?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Chapter_unitname(String tenantid,String course,String department,String stage,String subject)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Chapter/lookup_Chapter_unitname?tenantid="+tenantid+"&course="+course+"&department="+department+"&stage="+stage+"&subject="+subject+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }






                    
                     
                        

				}


			}
