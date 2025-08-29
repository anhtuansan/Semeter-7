using Microsoft.AspNetCore.SignalR;
using Microsoft.VisualStudio.Web.CodeGenerators.Mvc.Templates.BlazorIdentity.Pages.Manage;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Hubs
{
    public class RegisterHub : Hub
    {
        FuminiHotelManagementContext _context;

        public RegisterHub(FuminiHotelManagementContext context)
        {
            this._context = context;
        }
        public async Task ValidateRegistration(string email)
        {
            // Kiểm tra tính hợp lệ của địa chỉ email
            bool isValid = YourValidationLogic(email);

            // Gửi kết quả về client
            await Clients.Caller.SendAsync("ValidationResult", isValid);
        }

        private bool YourValidationLogic(string email)
        {
            // Logic kiểm tra tính hợp lệ của địa chỉ email ở đây
            var myUser = _context.Customers.Where(x =>
            x.EmailAddress == email).FirstOrDefault();

            // Ton tai email -> tra ve null
            if (myUser != null)
            {
                return false;
            }

            return true; 
        }
    }
}
