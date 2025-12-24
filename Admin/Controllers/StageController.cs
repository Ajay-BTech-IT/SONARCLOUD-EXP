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

                
                
                
				//This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 9:51:46 AM
				
                
                
                
                
				public class StageController : BaseController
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
                    private readonly ILogger<StageController> _logger;
                    
                    
                    
					public StageController(IConfiguration configuration,IHttpContextAccessor accessor,IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<StageController> logger):base( configuration)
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
	

					
			  public virtual IActionResult Add_Stage()
			  {
					return View();
			  }	
			  [HttpPost()]
			public virtual async Task<string> Add_Stage(StageModel model, IFormCollection collection)
			{
				string strReturnMessage = "";
				
				try
				{
					ModelState.Remove("Stageid");
					ModelState.Remove("createduser");
                    ModelState.Remove("craftmyapp_actionmethodname");
                    model.craftmyapp_actionmethodname="Add_Stage";
					if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
								model.createduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
								else
								return "Session Expired";
					
					
			 	 
					 if (ModelState.IsValid)
					 {
							 StageModelValidator validator = new StageModelValidator();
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
								 model.Stageid =Guid.NewGuid();
								 
                                 strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Stage/Add_Stage", model);
                                    
								 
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
                 
                 _logger.LogError(ex,"An exception occurred in - Stage / Add_Stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
               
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

				
			  public virtual async Task<IActionResult> Update_Stage(string Stageid)
			  {

                    string redirectTo="";
                    if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
                            DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
                            DataView dv = new DataView(SyllabusProrole_JSON);
                            dv.RowFilter = "controllername='Stage' AND viewname='list'";

                            if(dv.Count  >0){
                                redirectTo = dv[0]["actionmethodname"] as string;
							 
                            }

                            try{
                                     var jsonObjStage = await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/getById_Stage?Stageid="+Stageid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
                                if(jsonObjStage.Length > 2)
                                {
                                  
                                    var model = JsonConvert.DeserializeObject<StageModel>(jsonObjStage);


                
                                     
                                    return View("Add_Stage", model);
                                }
                                else
                                {
                    
                                    TempData["message"] = "Data Not Found - Contact Administrator";
                                    return RedirectToAction(redirectTo);
						 
                                }

                            }catch(Exception ex){
                               _logger.LogError(ex,"An exception occurred in - Stage / Update_Stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                                return RedirectToAction(redirectTo);
                            }

                    }
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }	
			  [HttpPost()]
				public virtual async Task<string> Update_Stage(StageModel model, IFormCollection collection)
				{
					string strReturnMessage = "";
					try
					{
							ModelState.Remove("Stageid");
                            ModelState.Remove("craftmyapp_actionmethodname");
                             model.craftmyapp_actionmethodname="Update_Stage";
							
							
							if(HttpContext.Session.GetString("SyllabusProloginUserID") != null)
					model.modifieduser =new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
					else
					return "Session Expired";
							

                            
							if (ModelState.IsValid)
							{
									StageModelValidator validator = new StageModelValidator();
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
                                        
										
                                        
                                        
                                        strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(),"api/Stage/Update_Stage", model);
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
                      _logger.LogError(ex,"An exception occurred in - Stage / Update_Stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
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
public virtual async Task<IActionResult> Remove_Stage(string Stageid)
			{
				string message = "";
				try
				{
						message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/Remove_Stage?Stageid="+Stageid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
						 if(message.Replace("\"","")=="201.1")
						{
							TempData["message"] = "Success";

						}else{
							TempData["errMessage"] = message.Replace("\"","");
						}
						
				
				
				}
				catch (Exception ex)
				{
                     _logger.LogError(ex,"An exception occurred in - Stage / Remove_Stage, Error Message : " + (ex.StackTrace != null ? $", Stack Trace: {ex.StackTrace.ToString()}" :ex.Message));
              
                
					 TempData["errMessage"] = ex.Message;
					 message = ex.Message;
				}

				string redirectTo="";
						if(HttpContext.Session.GetString("SyllabusProrole_JSON") != null){
					DataTable SyllabusProrole_JSON =HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
						 DataView dv = new DataView(SyllabusProrole_JSON);
						 dv.RowFilter = "controllername='Stage' AND viewname='list'";

						if(dv.Count  >0){
						    redirectTo = dv[0]["actionmethodname"] as string;
							 
						}

					}
				
				return RedirectToAction(redirectTo);
			}

                                        public virtual IActionResult Detail_Stage()
                                        {
                                            return View();
                                        }

			public virtual IActionResult Stage_List()
			{
				return View();
			}
				
			[HttpGet()]
			public virtual async Task<string> get_Stage_List(string tenantid
,string course
,string department
,string leveltype
)
			{
				
				return await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/Stage_List?tenantid="+tenantid+"&course="+course+"&department="+department+"&leveltype="+leveltype+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID")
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
											

				
			  public virtual async Task<string> getById_allinfo_Stage(string Stageid)
			  {
					return await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/getById_allinfo_Stage?Stageid="+Stageid);
					 
			  }
[HttpGet()]
			    public virtual async Task<string> lookup_Stage_course(String tenantid)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/lookup_Stage_course?tenantid="+tenantid+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }
[HttpGet()]
			    public virtual async Task<string> lookup_Stage_department(String tenantid,String course)
			    {
                    
				    return await ApiClient.Get_ApiValues(getHttpClient(), "api/Stage/lookup_Stage_department?tenantid="+tenantid+"&course="+course+"&loginUserID="+HttpContext.Session.GetString("SyllabusProloginUserID"));
			    }






                    
                     
                        

				}


			}
