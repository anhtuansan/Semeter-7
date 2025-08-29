using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.CustomerOrder
{
        public class OrderModel : PageModel
        {
            private readonly Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext _context;

            public OrderModel(Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext context)
            {
                _context = context;
            }

            [BindProperty]
            public RoomInformation RoomInformation { get; set; } = default!;

            public async Task<IActionResult> OnGetAsync(int? id)
            {
                if (id == null)
                {
                    return NotFound();
                }

                var roominformation = await _context.RoomInformations.FirstOrDefaultAsync(m => m.RoomId == id);
                if (roominformation == null)
                {
                    return NotFound();
                }
                RoomInformation = roominformation;
                //ViewData["RoomTypeId"] = new SelectList(_context.RoomTypes, "RoomTypeId", "RoomTypeId");
                return Page();
            }

            // To protect from overposting attacks, enable the specific properties you want to bind to.
            // For more details, see https://aka.ms/RazorPagesCRUD.
            public async Task<IActionResult> OnPostAsync()
            {



            RoomInformation.RoomStatus = 0;
            _context.Entry(RoomInformation).State = EntityState.Modified;
            //_context.Attach(RoomInformation).State = EntityState.Modified;

            await _context.SaveChangesAsync();


            //cho vao bang bookingReservation
            //BookingReservation  bookingReservation = 
            BookingReservation b = new BookingReservation();
            Random rnd = new Random();
            int num = rnd.Next();
            b.BookingReservationId = num;

            DateTime now = DateTime.Now;
            DateOnly dateNow = DateOnly.FromDateTime(now);
            b.BookingDate = dateNow;

            b.TotalPrice = RoomInformation.RoomPricePerDay;

            int cusId = HttpContext.Session.GetInt32("CustomerID") ?? default(int);
            b.CustomerId = cusId;

            b.BookingStatus = 1;

            _context.BookingReservations.Add(b);
            await _context.SaveChangesAsync();

            // cho vao booking detail
            BookingDetail bDetail = new BookingDetail();
            bDetail.BookingReservationId = b.BookingReservationId;
            bDetail.RoomId = RoomInformation.RoomId;
            bDetail.StartDate = b.BookingDate ?? default(DateOnly);
            bDetail.EndDate = b.BookingDate ?? default(DateOnly);
            bDetail.ActualPrice = RoomInformation.RoomPricePerDay;
            _context.BookingDetails.Add(bDetail);
            await _context.SaveChangesAsync();


            // return RedirectToPage("/DoanhPage/CustomerOrder/Index");
            return RedirectToPage("/DoanhPage/CustomerOrder/Completed");
        }

            private bool RoomInformationExists(int id)
            {
                return _context.RoomInformations.Any(e => e.RoomId == id);
            }
        }
    }
