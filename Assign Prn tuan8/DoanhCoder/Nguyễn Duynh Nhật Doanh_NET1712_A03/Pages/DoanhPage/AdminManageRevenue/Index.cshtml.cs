using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.AdminManageRevenue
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
        public String? StartDate { get; set; }

        [BindProperty(SupportsGet = true)]
        public String? EndDate { get; set; }

        public int TotalRoom {  get; set; }

        public decimal? Revenue {  get; set; }

        public async Task OnGetAsync()
        {
            Customer = await _context.Customers.ToListAsync();
        }

        public async Task OnPostAsync()
        {
            string format = "yyyy-MM-ddTHH:mm";

            DateTime startdate;
            DateTime enddate;

            DateTime.TryParseExact(StartDate, format, System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out startdate);
            DateTime.TryParseExact(EndDate, format, System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out enddate);

            DateOnly dateOnlyStart = DateOnly.FromDateTime(startdate);
            DateOnly dateOnlyEnd = DateOnly.FromDateTime(enddate);

            Revenue = _context.BookingDetails.Where(b => (b.StartDate >= dateOnlyStart && b.EndDate > dateOnlyStart) && (b.StartDate < dateOnlyEnd && b.EndDate <= dateOnlyEnd)).Sum(b => b.ActualPrice);
            TotalRoom = _context.BookingDetails.Where(b => (b.StartDate >= dateOnlyStart && b.EndDate > dateOnlyStart) && (b.StartDate < dateOnlyEnd && b.EndDate <= dateOnlyEnd)).Count();
        }
    }
}
