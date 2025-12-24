namespace SyllabusProWebApi.Controllers
				{
					using System;
					using System.Data;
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
					
					 //This code generated from tDev Powered by Mahat, Build Number :#2024-01-001(Updated on 06-01-2024 12:57PM) on 7/16/2025 6:50:10 AM
					[Route("api/[controller]/[action]")]
					public class lookupsController : Controller
					{
						public lookupsController(IOptions<ConnectionSettings> connectionSettings, ILoggerFactory loggerFactory, IConfiguration configuration)
						{
							_configuration = configuration;
				_logger = loggerFactory.CreateLogger<lookupsController>();
				_connectionSettings = connectionSettings;
				objlookupsDAL = new lookupsDAL(_connectionSettings.Value.ConnectionString)
				;
						}
						private lookupsDAL objlookupsDAL;
						private IOptions<ConnectionSettings> _connectionSettings;
						private ILogger _logger;
						private IConfiguration _configuration;
						[HttpPost()]
						[ActionName("ins_lookups")]
						public virtual string ins_lookups([FromBody]lookupsModel model)
						{
							string message = objlookupsDAL.ins_lookups(model);
							return message;
						}
						[HttpGet()]
						[ActionName("get_lookups")]
						public virtual System.Data.DataTable get_lookups()
						{
							DataTable dtlookups = new DataTable();
							try
							{
									dtlookups = objlookupsDAL.get_lookups();
							}
							catch (Exception ex)
							{
									_logger.LogError(ex.Message);
							}
							return dtlookups
							;
						}
						[HttpGet()]
						[ActionName("getById_lookups")]
						public virtual System.Data.DataTable getById_lookups(string id)
						{
							DataTable dt = objlookupsDAL.getById_lookups(id);
							return dt;
						}
						
						[HttpGet()]
						[ActionName("get_lookups_by_entity")]
						public virtual System.Data.DataTable get_lookups_by_entity(string id)
						{
							DataTable dt = objlookupsDAL.get_lookups_by_entity(id);
							return dt;
						}
						
						
						
						
					}
				}
				
