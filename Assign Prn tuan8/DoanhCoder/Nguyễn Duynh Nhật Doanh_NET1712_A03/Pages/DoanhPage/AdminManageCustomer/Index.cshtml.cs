using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.AdminManageCustomer
{
    public class IndexModel : PageModel
    {
        private readonly Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext _context;

        public IndexModel(Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext context)
        {
            _context = context;
        }

        public IList<Customer> Customer { get;set; } = default!;


        [BindProperty(SupportsGet = true)]
        public string? SearchString { get; set; }

        public async Task OnGetAsync()
        {
            Customer = await _context.Customers.ToListAsync();
        }

        public async Task OnPostAsync()
        {
            //Search customer meet the search string
            var customers = from c in _context.Customers
                         select c ;
            if (!string.IsNullOrEmpty(SearchString))
            {
                customers = customers.Where(s => s.EmailAddress.Contains(SearchString)
                                            || s.CustomerFullName.Contains(SearchString)
                                            || s.Telephone.Contains(SearchString)
                                            || s.CustomerBirthday.ToString().Contains(SearchString)
                                            || s.CustomerStatus.ToString().Contains(SearchString)
                                            || s.Password.Contains(SearchString) 
                                            );            }
            Customer = await customers.ToListAsync();
        }
    }
}
