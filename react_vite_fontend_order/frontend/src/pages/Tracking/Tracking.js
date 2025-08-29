import React, { useState } from "react";
import SpecialOffers from "../../components/home/SpecialOffers/SpecialOffers";
import Breadcrumbs from "../../components/pageProps/Breadcrumbs";
import "./Tracking.css";
import { ToastContainer, toast } from 'react-toastify';
import 'react-toastify/dist/ReactToastify.css';
import { MapPin } from 'react-feather';


const Tracking = () => {
    const [prevLocation] = useState("");

    const formArray = [1, 2, 3,4,5];
  const [formNo, setFormNo] = useState(formArray[0])
  const [state, setState] = useState({
    name: '',
    dept: '',
    batch: '',
    varsity: '',
    session: '',
    address: '',
    district: '',
    thana: '',
    post: ''
  })
  const inputHandle = (e) => {
    setState({
      ...state,
      [e.target.name]: e.target.value
    })
  }
  const next = () => {
    toast.success('form submit success')
    setFormNo(formNo + 1)
  }
  const pre = () => {
    setFormNo(formNo - 1)
  }
  const finalSubmit = () => {
    toast.success('form submit success')
  }



  return (
    <div className="max-w-container mx-auto">
      <Breadcrumbs title="Theo dõi đơn hàng" prevLocation={prevLocation} />
      <div className="pb-10">
        
      <div className="w-screen h-screen bg-slate-300 flex justify-center items-center">
      <ToastContainer />
      <div className="card w-[670px] rounded-md shadow-md bg-white p-5">
        <div className='flex justify-center items-center'>
          {
            formArray.map((v, i) => <><div className={`w-[35px] my-3 text-white rounded-full ${formNo - 1 === i || formNo - 1 === i + 1 || formNo === formArray.length ? 'bg-blue-500' : 'bg-slate-400'} h-[35px] flex justify-center items-center`}>
              {v}
            </div>
              {
                i !== formArray.length - 1 && <div className={`w-[85px] h-[2px] ${formNo === i + 2 || formNo === formArray.length ? 'bg-blue-500' : 'bg-slate-400'}`}></div>
              }
            </>)
          }
        </div>
        {
          formNo === 1 && <div>
            <h3 className="text-xl font-bold mb-8 text-green-600">Đã xác nhận đơn hàng</h3>
      <div className="grid grid-cols-1 gap-8 sm:grid-cols-2">
        {/* Sản phẩm 1 */}
        <div className="flex items-center mb-8 sm:mb-0">
          <img src="https://cdn.tgdd.vn/Files/2022/08/08/1453871/man-hinh-may-tinh-do-phan-giai-4k-la-gi-thoi-diem-9.jpg" alt="Sản phẩm 1" className="w-24 h-24 object-cover rounded mr-4" />
          <div>
            <h2 className="text-lg font-semibold">Laptop dell 192</h2>
            <p className="text-gray-500">Giá: $100</p>
          </div>
        </div>
        {/* Sản phẩm 2 */}
        <div className="flex items-center">
          <img src="https://fptshop.com.vn/Uploads/Originals/2020/9/29/637369735917636373_huong-dan-cach-cai-dat-hinh-nen-may-tinh-win-10-don-gian-8.jpg" alt="Sản phẩm 2" className="w-24 h-24 object-cover rounded mr-4" />
          <div>
            <h2 className="text-lg font-semibold">Laptop mac os 297</h2>
            <p className="text-gray-500">Giá: $80</p>
          </div>
        </div>
      </div>
            <div className='mt-4 flex justify-center items-center'>
              <button onClick={next} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Next</button>
            </div>
          </div>
        }

        {
          formNo === 2 && <div>
           <h2 className="text-lg font-bold flex items-center mb-2 text-green-600">
        <MapPin className="mr-2" /> Đã xác nhận thông tin thanh toán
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
            <div className='mt-4 gap-3 flex justify-center items-center'>
              <button onClick={pre} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Previous</button>
              <button onClick={next} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Next</button>
            </div>
          </div>
        }

        {
          formNo === 3 && <div>
           <h1 className="text-xl font-bold flex items-center mb-8 text-green-600">
        <svg className="w-8 h-8 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M7 4c0-1.667 1.333-3 3-3s3 1.333 3 3c0 1.581-1.189 2.878-2.727 2.99L10 14.997l-2.273-8.007C8.189 6.878 7 5.581 7 4zM19 8h-1.138a3.001 3.001 0 0 1-5.724 0H10c-1.667 0-3 1.333-3 3v4h14V8zm-1 5H6v3h12v-3z"></path>
        </svg>
       Đã Giao Cho Đơn Vị Vận Chuyển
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
            <div className='mt-4 gap-3 flex justify-center items-center'>
              <button onClick={pre} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Previous</button>
              <button onClick={next} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Next</button>
            </div>
          </div>
        }

        {
          formNo === 4 && <div>
           <h1 className="text-3xl font-bold text-green-600">Đã nhận được hàng</h1>
           <p className="text-green-600">Mã đơn hàng: FY 12312</p>
            <div className='mt-4 gap-3 flex justify-center items-center'>
              <button onClick={pre} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Previous</button>
              <button onClick={next} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Next</button>
            </div>
          </div>
        }

        {
          formNo === 5 && <div>
           <h1 className="text-3xl font-bold text-green-600">Đơn hàng đã hoàn thành</h1>
           <p className="text-green-600">Mã đơn hàng: FY 12312</p>
            <div className='mt-4 gap-3 flex justify-center items-center'>
              <button onClick={pre} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Previous</button>
              <button onClick={finalSubmit} className='px-3 py-2 text-lg rounded-md w-full text-white bg-blue-500'>Submit</button>
            </div>
          </div>
        }

      </div>
    </div>

      </div>
    </div>
  );
};

export default Tracking;
