using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages
{
    public class IndexModel : PageModel
    {
        private readonly FuminiHotelManagementContext context;
        private readonly IConfiguration _configuration;

        [BindProperty]
        public string Email { get; set; }
        [BindProperty]
        public string Password { get; set; }

        [BindProperty]
        public string Message { get; set; }


        public IndexModel(FuminiHotelManagementContext context, IConfiguration configuration)
        {
            this.context = context;
            _configuration = configuration;
        }

        public void OnGet()
        {
        }



        public IActionResult OnPost()
        {
            var myUser = context.Customers.Where(x =>
            x.EmailAddress == Email && x.Password == Password).FirstOrDefault();

            string email = _configuration["Email"];
            string password = _configuration["Password"];

            Boolean b = (email == Email && password == Password);

            if (myUser != null)
            {
                HttpContext.Session.SetInt32("CustomerID", myUser.CustomerId);
                HttpContext.Session.SetString("Email", myUser.EmailAddress);
                HttpContext.Session.SetString("Role", "customer");
                return RedirectToPage("/DoanhPage/CustomerPage");
            }

            if (b)
            {
                HttpContext.Session.SetString("Email", email);
                HttpContext.Session.SetString("Role", "admin");
                return RedirectToPage("/DoanhPage/AdminPage");
            }

            Message = "Login failed";
            return null;
        }
    }
}

