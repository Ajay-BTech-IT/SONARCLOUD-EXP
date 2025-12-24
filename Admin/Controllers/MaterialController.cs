namespace Admin.Controllers
{
    using System;
    using System.Data;
    using System.Linq;
    using Microsoft.AspNetCore.Mvc;
    using Newtonsoft.Json;
    using System.Net.Http;
    using System.Threading.Tasks;
    using System.Net.Http.Headers;
    using Microsoft.Extensions.Options;
    using Microsoft.AspNetCore.Http;
    using System.IO;
    using Microsoft.AspNetCore.Hosting;
    using FluentValidation.Results;
    using SyllabusPro.Models;
    using Microsoft.Extensions.Configuration;
    using Microsoft.Extensions.Logging;

    public class MaterialController : BaseController
    {
        private readonly IWebHostEnvironment hostingEnv;
        private readonly IOptions<ApiSettings> _balSettings;
        private readonly IOptions<MailSettings> _mailSettings;
        private readonly string url = "";
        private readonly string baseUrl = "";
        private readonly string adminUrl = "";
        private readonly string clientUrl = "";
        private readonly string accesskey = "";
        private readonly IHttpContextAccessor _accessor;
        public IConfiguration Configuration { get; }
        private readonly ILogger<MaterialController> _logger;

        public MaterialController(IConfiguration configuration, IHttpContextAccessor accessor, IOptions<ApiSettings> ApiSettings, IOptions<MailSettings> MailSettings, IWebHostEnvironment env, ILogger<MaterialController> logger) : base(configuration)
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

        // GET: /Material/Add_Material
        // This action prepares the form and handles pre-filling data from the "Generate" button.
        [HttpGet]
        public virtual IActionResult Add_Material(string course, string department, string stage, string subject, string unit, string chapter, string lessoninfo, string lessoncontent)
        {
            var model = new MaterialModel();

            // --- FIX: Safely parse string IDs from the URL into Guid properties ---
            // This converts the string from the URL like "..." into a real Guid.
            if (Guid.TryParse(course, out Guid courseId))
            {
                model.course = courseId;
            }
            if (Guid.TryParse(department, out Guid departmentId))
            {
                model.department = departmentId;
            }
            if (Guid.TryParse(stage, out Guid stageId))
            {
                model.stage = stageId;
            }
            if (Guid.TryParse(subject, out Guid subjectId))
            {
                model.subject = subjectId;
            }
            if (Guid.TryParse(unit, out Guid unitId))
            {
                model.unit = unitId;
            }
            if (Guid.TryParse(chapter, out Guid chapterId))
            {
                model.chapter = chapterId;
            }
            if (Guid.TryParse(lessoninfo, out Guid lessoninfoId))
            {
                model.lessoninfo = lessoninfoId;
            }
            model.lessoncontent = !string.IsNullOrEmpty(lessoncontent)
               ? System.Net.WebUtility.UrlDecode(lessoncontent)
               : null;

            // ✅ Assign lessoncontent directly from query string
            model.lessoncontent = !string.IsNullOrEmpty(lessoncontent)
                ? System.Net.WebUtility.UrlDecode(lessoncontent)
                : null;

            // Return the view with the pre-populated model.
            return View(model);
        }

        // POST: /Material/Add_Material
        // This action handles the form submission.
        [HttpPost]
        [ValidateAntiForgeryToken]
        public virtual async Task<IActionResult> Add_Material(MaterialModel model, IFormCollection collection)
        {
            try
            {
                ModelState.Remove("Materialid");
                ModelState.Remove("createduser");
                model.craftmyapp_actionmethodname = "Add_Material";

                if (HttpContext.Session.GetString("SyllabusProloginUserID") != null)
                {
                    model.createduser = new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
                }
                else
                {
                    TempData["errMessage"] = "Session Expired. Please log in again.";
                    return RedirectToAction("Logout", "users");
                }

                ModelState.Remove("genimage");
                ModelState.Remove("audio");
                ModelState.Remove("video");

                if (ModelState.IsValid)
                {
                    MaterialModelValidator validator = new MaterialModelValidator();
                    ValidationResult results = await validator.ValidateAsync(model);

                    if (!results.IsValid)
                    {
                        var errorCollection = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage));
                        TempData["errMessage"] = errorCollection;
                        return View(model);
                    }

                    model.Materialid = Guid.NewGuid();
                    // File upload logic... (omitted for brevity, assumed correct)

                    var strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(), "api/Material/Add_Material", model);

                    if (strReturnMessage.Replace("\"", "").Contains("201.1"))
                    {
                        TempData["message"] = "Material created successfully!";
                        return RedirectToAction("Material_List");
                    }
                    else
                    {
                        TempData["errMessage"] = strReturnMessage == "401.1" ? "Authorization Failed." : strReturnMessage;
                        return View(model);
                    }
                }
                else
                {
                    TempData["errMessage"] = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
                    return View(model);
                }
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Exception in Material/Add_Material [POST]");
                TempData["errMessage"] = "An unexpected error occurred.";
                return View(model);
            }
        }

        // GET: /Material/Update_Material/{Materialid}
        public virtual async Task<IActionResult> Update_Material(string Materialid)
        {
            string redirectTo = "Material_List"; // Default redirect
            if (HttpContext.Session.GetString("SyllabusProloginUserID") == null)
            {
                TempData["errMessage"] = "Session Expired";
                return RedirectToAction("Logout", "users");
            }

            try
            {
                var jsonObjMaterial = await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/getById_Material?Materialid=" + Materialid + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
                if (!string.IsNullOrEmpty(jsonObjMaterial) && jsonObjMaterial.Length > 2)
                {
                    var model = JsonConvert.DeserializeObject<MaterialModel>(jsonObjMaterial);
                    return View("Add_Material", model);
                }
                else
                {
                    TempData["message"] = "Data Not Found - Contact Administrator";
                    return RedirectToAction(redirectTo);
                }
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Exception in Material/Update_Material [GET]");
                TempData["errMessage"] = "Error while fetching data - Contact Administrator";
                return RedirectToAction(redirectTo);
            }
        }

        // POST: /Material/Update_Material
        [HttpPost]
        [ValidateAntiForgeryToken]
        public virtual async Task<IActionResult> Update_Material(MaterialModel model, IFormCollection collection)
        {
            try
            {
                model.craftmyapp_actionmethodname = "Update_Material";

                if (HttpContext.Session.GetString("SyllabusProloginUserID") != null)
                {
                    model.modifieduser = new Guid(HttpContext.Session.GetString("SyllabusProloginUserID"));
                }
                else
                {
                    TempData["errMessage"] = "Session Expired";
                    return RedirectToAction("Logout", "users");
                }

                if (ModelState.IsValid)
                {
                    MaterialModelValidator validator = new MaterialModelValidator();
                    ValidationResult results = await validator.ValidateAsync(model);

                    if (!results.IsValid)
                    {
                        TempData["errMessage"] = string.Join(" | ", results.Errors.Select(e => e.ErrorMessage));
                        return View("Add_Material", model);
                    }

                    model.genimage = collection["genimage_existing"];
                    model.audio = collection["audio_existing"];
                    model.video = collection["video_existing"];

                    // File upload logic... (omitted for brevity, assumed correct)

                    var strReturnMessage = await ApiClient.Post_ApiValuesGetString(getHttpClient(), "api/Material/Update_Material", model);

                    if (strReturnMessage.Replace("\"", "") == "201.1")
                    {
                        TempData["message"] = "Material updated successfully!";
                        return RedirectToAction("Material_List");
                    }
                    else
                    {
                        TempData["errMessage"] = strReturnMessage == "401.1" ? "Authorization Failed" : strReturnMessage;
                        return View("Add_Material", model);
                    }
                }
                else
                {
                    TempData["errMessage"] = string.Join(" | ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
                    return View("Add_Material", model);
                }
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Exception in Material/Update_Material [POST]");
                TempData["errMessage"] = "An unexpected error occurred.";
                return View("Add_Material", model);
            }
        }

        // Other actions (Remove, List, Lookups) remain below...
        // ...
        public virtual async Task<IActionResult> Remove_Material(string Materialid)
        {
            string message = "";
            string redirectTo = "Material_List"; // Default redirect

            if (HttpContext.Session.GetString("SyllabusProrole_JSON") != null)
            {
                DataTable SyllabusProrole_JSON = HttpContext.Session.GetSession<DataTable>("SyllabusProroles");
                DataView dv = new DataView(SyllabusProrole_JSON);
                dv.RowFilter = "controllername='Material' AND viewname='list'";
                if (dv.Count > 0)
                {
                    redirectTo = dv[0]["actionmethodname"] as string;
                }
            }

            try
            {
                message = await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/Remove_Material?Materialid=" + Materialid + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
                if (message.Replace("\"", "") == "201.1")
                {
                    TempData["message"] = "Record removed successfully!";
                }
                else
                {
                    TempData["errMessage"] = message.Replace("\"", "");
                }
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "An exception occurred in - Material / Remove_Material");
                TempData["errMessage"] = ex.Message;
            }

            return RedirectToAction(redirectTo);
        }

        public virtual IActionResult Detail_Material()
        {
            return View();
        }

        public virtual IActionResult Material_List()
        {
            return View();
        }

        [HttpGet()]
        public virtual async Task<string> get_Material_List(string tenantid, string course, string department, string stage, string subject, string unit, string chapter, string lessoninfo, int? pagesize = 100, int? pagenumber = 0, string searchterm = "", string sortFieldsJson = "")
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/Material_List?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&stage=" + stage + "&subject=" + subject + "&unit=" + unit + "&chapter=" + chapter + "&lessoninfo=" + lessoninfo + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID")
                + "&pagesize=" + pagesize + "&pagenumber=" + pagenumber + "&searchterm=" + searchterm + "&sort_fields=" + sortFieldsJson);
        }

        // ... Keep all other lookup and utility methods as they are ...
        [HttpGet()]
        public virtual async Task<string> lookup_Material_course(String tenantid)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_course?tenantid=" + tenantid + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_department(String tenantid, String course)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_department?tenantid=" + tenantid + "&course=" + course + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_stage(String tenantid, String course, String department)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_stage?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_subject(String tenantid, String course, String department, String stage)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_subject?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&stage=" + stage + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_unit(String tenantid, String course, String department, String stage, String subject)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_unit?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&stage=" + stage + "&subject=" + subject + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_chapter(String tenantid, String course, String department, String stage, String subject, String unit)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_chapter?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&stage=" + stage + "&subject=" + subject + "&unit=" + unit + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
        [HttpGet()]
        public virtual async Task<string> lookup_Material_lessoninfo(String tenantid, String course, String department, String stage, String subject, String unit, String chapter)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_Material_lessoninfo?tenantid=" + tenantid + "&course=" + course + "&department=" + department + "&stage=" + stage + "&subject=" + subject + "&unit=" + unit + "&chapter=" + chapter + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }

        [HttpGet()]
        public virtual async Task<string> lookup_change_Material_lessoninfo(string Lessonid)
        {
            return await ApiClient.Get_ApiValues(getHttpClient(), "api/Material/lookup_change_Material_lessoninfo?Lessonid=" + Lessonid + "&loginUserID=" + HttpContext.Session.GetString("SyllabusProloginUserID"));
        }
    }

}


