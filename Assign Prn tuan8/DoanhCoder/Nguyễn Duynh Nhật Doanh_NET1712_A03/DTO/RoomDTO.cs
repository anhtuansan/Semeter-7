namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.DTO
{
    public class RoomDTO
    {
        public int RoomID { get; set; } 
        public string RoomNumber { get; set; }
        public string RoomDetailDescription { get; set; }
        public int RoomMaxCapacity { get; set; }
        public string RoomTypeName { get; set; }
        public int RoomStatus { get; set; }

        public decimal RoomPricePerDay { get; set; }
    }
}
