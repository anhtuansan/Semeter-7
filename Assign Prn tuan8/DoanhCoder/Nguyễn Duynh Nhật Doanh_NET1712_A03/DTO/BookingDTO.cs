namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.DTO
{
    public class BookingDTO
    {
        public int BookingReservationID { get; set; }
        public int RoomID { get; set; }
        public string RoomNumber { get; set; }
        public decimal? ActualPrice { get; set; }


        public DateOnly StartDate { get; set; }
        public DateOnly EndDate { get; set;}
        public DateOnly? BookingDate { get; set;}


        public int CustomerID { get; set; } 
        public string CustomerFullName { get; set; }
        public string Telephone {  get; set; }
    }
}
