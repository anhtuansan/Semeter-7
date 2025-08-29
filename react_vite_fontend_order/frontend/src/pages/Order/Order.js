import React, { useState } from "react";
import { MapPin } from 'react-feather';
import Breadcrumbs from "../../components/pageProps/Breadcrumbs";
import { FaShoppingBag } from 'react-icons/fa';
import { FaAngleRight } from 'react-icons/fa';

const OrderItem = ({ imageSrc, productDescription, productName, quantity, oldPrice, newPrice }) => {
    return (
      <div className="flex items-center border-b border-gray-300 pb-4 mb-4">
        <img src={imageSrc} alt={productName} className="w-24 h-24 object-cover rounded-lg mr-4" />
        <div>
          <p className="font-semibold">{productDescription}</p>
          <p className="text-sm text-gray-500">{productName}</p>
          <p className="text-sm text-gray-500">Số lượng: {quantity}</p>
          <div className="flex items-center">
            {oldPrice && <p className="text-sm text-gray-500 line-through mr-2">{oldPrice}</p>}
            <p className="text-red-600 font-semibold">{newPrice}</p>
          </div>
        </div>
        <p className="ml-auto text-right font-semibold">{(quantity * newPrice).toFixed(2)}</p>
      </div>
    );
  };


const Order = () => {
  const [prevLocation] = useState("");
    
  return (
    <div className="max-w-container mx-auto">
      <Breadcrumbs title="Order" prevLocation={prevLocation} />
      <div className="pb-10">

      <div className="bg-gray-100 p-4 rounded-md">
      <h1 className="text-2xl font-bold flex items-center mb-8">
        <svg className="w-8 h-8 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M7 4c0-1.667 1.333-3 3-3s3 1.333 3 3c0 1.581-1.189 2.878-2.727 2.99L10 14.997l-2.273-8.007C8.189 6.878 7 5.581 7 4zM19 8h-1.138a3.001 3.001 0 0 1-5.724 0H10c-1.667 0-3 1.333-3 3v4h14V8zm-1 5H6v3h12v-3z"></path>
        </svg>
        Thông Tin Vận Chuyển
      </h1>
      <div className="bg-white rounded-lg shadow-md p-6">
        <div className="flex items-center mb-4">
          <p className="font-semibold mr-2">Loại vận chuyển:</p>
          <p className="text-green-600">Nhanh</p>
        </div>
        <div className="flex items-center mb-4">
          <p className="font-semibold mr-2">Công ty vận chuyển:</p>
          <p>ABC Shipping</p>
        </div>
        <div className="flex items-center mb-4">
          <p className="font-semibold mr-2">Trạng thái:</p>
          <p className="text-green-600">Đã rời kho</p>
        </div>
        <div className="flex items-center mb-4">
          <p className="font-semibold mr-2">Thời gian:</p>
          <p>12:30, 11 tháng 3, 2024</p>
        </div>
      </div>
      </div>
        <div className="mb-4"></div>
      <div className="bg-gray-100 p-4 rounded-md">
      <h2 className="text-lg font-bold flex items-center mb-2">
        <MapPin className="mr-2" /> Địa chỉ nhận hàng
      </h2>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Tên:</span>
        <span>Nguyen Thi Ly</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Địa chỉ:</span>
        <span>Vo Nguyen Giap</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Thành phố:</span>
        <span>Da Nang</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Quận/Huyện:</span>
        <span>Thanh Khe</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Tỉnh/Thành phố:</span>
        <span>Thua thien hue</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Mã bưu điện:</span>
        <span>889900</span>
      </div>
      <div className="flex items-start mb-2">
        <span className="mr-2 font-bold">Số điện thoại:</span>
        <span>033556789</span>
      </div>
    </div>

    <div className="mb-4"></div> {/* Thêm khoảng cách giữa thông tin địa chỉ và thông tin đơn hàng */}
      {/* Thông tin đơn hàng */}
      
      <div className="bg-gray-100 p-4 rounded-md">
      <h2 className="text-lg font-bold mb-2">Thông tin đơn hàng</h2>     
      <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
        <OrderItem
          imageSrc="https://surfacecu.com.vn/wp-content/uploads/2020/05/surface-laptop-3-a2-1.jpg"
          productDescription="Miêu tả sản phẩm 1"
          productName="Tên Sản Phẩm 1"
          quantity={1}
          oldPrice="100.00"
          newPrice="80.00"
        />
        <hr className="md:hidden my-4 border-gray-300" /> {/* Thêm dòng ngăn cách cho màn hình nhỏ */}
        <OrderItem
          imageSrc="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSl9pDM-TjZeQCfqFRrWDFrN4g_8KuH2QshrG1CM7fDpa9IssPW6c7ZRzQMA9yXghdwIgQ&usqp=CAU"
          productDescription="Miêu tả sản phẩm 2"
          productName="Tên Sản Phẩm 2"
          quantity={2}
          newPrice="50.00"
        />
      </div>
      <div className="mt-8">
        <p className="text-xl font-semibold text-right">Tổng cộng: $230.00</p>
      </div>
      </div>    
      <div className="mb-4"></div>
      <div className="bg-gray-100 p-4 rounded-md">
      <div className="flex items-center">
      <FaShoppingBag className="text-yellow-500 mr-2" size={20} />
      <p className="text-lg font-semibold text-gray-700">Shoppe Voucher</p>
      <p className="ml-auto flex items-center text-lg text-green-500 border border-green-500 rounded-md px-2 py-1">
        Miễn phí vận chuyển   
      </p>
      <span className="ml-1"><FaAngleRight size={30} /></span> {/* Icon > */}
    </div>
      </div>

      <div className="mb-4"></div>
      <div className="bg-gray-100 p-4 rounded-md flex justify-between items-center">
  <button className="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
    Đặt Hàng
  </button>
  <div className="text-right">
    <p className="text-lg font-semibold">Thành tiền: $230.00</p>
    
  </div>
</div>

      </div>
    </div>
  );
};

export default Order;
