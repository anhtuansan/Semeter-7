using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.DTO;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.AdminManageBooking
{
    public class IndexModel : PageModel
    {
        private readonly Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext _context;

        public IndexModel(Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext context)
        {
            _context = context;
        }

        public IList<BookingDTO> BookingDTOList { get; set; } = default!;

        public async Task OnGetAsync()
        {
         
            var query = (from bookingDetail in _context.BookingDetails
                        join roomInformation in _context.RoomInformations
                        on bookingDetail.RoomId equals roomInformation.RoomId
                        join bookingReservation in _context.BookingReservations
                        on bookingDetail.BookingReservationId equals bookingReservation.BookingReservationId
                        join customer in _context.Customers
                        on bookingReservation.CustomerId equals customer.CustomerId
                        select new BookingDTO
                        {
                            BookingReservationID = bookingDetail.BookingReservationId,
                            RoomID = bookingDetail.RoomId,
                            RoomNumber = roomInformation.RoomNumber,
                            ActualPrice = bookingDetail.ActualPrice,
                            StartDate = bookingDetail.StartDate,
                            EndDate = bookingDetail.EndDate,
                            BookingDate = bookingReservation.BookingDate,
                            CustomerID = bookingReservation.CustomerId,
                            CustomerFullName = customer.CustomerFullName,
                            Telephone = customer.Telephone
                        }).OrderByDescending(x => x.BookingDate);

            

            BookingDTOList = await query.ToListAsync();

        }
    }
}
