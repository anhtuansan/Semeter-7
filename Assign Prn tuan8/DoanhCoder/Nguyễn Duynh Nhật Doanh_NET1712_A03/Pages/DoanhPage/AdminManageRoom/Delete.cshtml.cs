using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Pages.DoanhPage.AdminManageRoom
{
    public class DeleteModel : PageModel
    {
        private readonly Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext _context;

        public DeleteModel(Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models.FuminiHotelManagementContext context)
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
            else
            {
                RoomInformation = roominformation;
            }
            return Page();
        }

        public async Task<IActionResult> OnPostAsync(int? id)
        {
            if (id == null)
            {
                return NotFound();
            }

            var roominformation = await _context.RoomInformations.FindAsync(id);
            var bookingDetail = await _context.BookingDetails.FirstOrDefaultAsync(m => m.RoomId == id);

            // Khi id có trong booking details
            if (bookingDetail != null)
            {
                if (roominformation != null)
                {
                    roominformation.RoomStatus = 0;
                    RoomInformation = roominformation;
                    _context.RoomInformations.Update(RoomInformation);
                    await _context.SaveChangesAsync();
                }
            }
            else
            {
                // Khi id khong co trong booking details -> remove
                if (roominformation != null)
                {
                    RoomInformation = roominformation;
                    _context.RoomInformations.Remove(RoomInformation);
                    await _context.SaveChangesAsync();
                }
            }

            return RedirectToPage("./Index");
        }
    }
}
