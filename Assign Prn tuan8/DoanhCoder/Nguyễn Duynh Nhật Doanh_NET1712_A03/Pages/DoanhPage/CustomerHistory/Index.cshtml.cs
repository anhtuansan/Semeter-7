using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.DTO;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.CustomerHistory
{
    public class IndexModel : PageModel
    {
        private readonly Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext _context;

        public IndexModel(Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext context)
        {
            _context = context;
        }

        //public IList<BookingReservation> BookingReservation { get;set; } = default!;
        public IList<HistoryDTO> HistoryList { get; set; } = default!;

        public async Task OnGetAsync()
        {
            int cusId = HttpContext.Session.GetInt32("CustomerID") ?? default(int);
           

            var query = (from bookingReservation in _context.BookingReservations
                         join bookingDetail in _context.BookingDetails
                         on bookingReservation.BookingReservationId equals bookingDetail.BookingReservationId
                         join roomInformation in _context.RoomInformations
                         on bookingDetail.RoomId equals roomInformation.RoomId
                         where bookingReservation.CustomerId == cusId
                         
                        select new HistoryDTO
                         {
                             RoomNumber = roomInformation.RoomNumber,
                             ActualPrice  = roomInformation.RoomPricePerDay,
                             BookingDate = bookingReservation.BookingDate
                         }).OrderByDescending(x => x.BookingDate);
            HistoryList = await query.ToListAsync();
        }
    }
}
