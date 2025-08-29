import { useState, useEffect } from "react";
import { authApi } from "../../service/auth.servive";
import { useNavigate } from "react-router-dom";
import { useLocation } from "react-router-dom";
import { toast } from "react-toastify";

const VerifyCode = () => {
  const [otp, setOtp] = useState("");
  const nav = useNavigate();
  const location = useLocation();
  const email = new URLSearchParams(location.search).get("email");

  const accesstoken = localStorage.getItem("access_token");

  useEffect(() => {
    if (accesstoken) {
      nav("/");
    }
  }, [accesstoken, nav]);

  const handleChange = (e) => {
    setOtp(e.target.value);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const result = await authApi.verifyOtp({ email, otp });

      console.log("Verification result:", result);
      // toast.success(`Wellcome ${email} !`);
      toast.success(`Register successfully !`);
      nav("/signin");
    } catch (error) {
      toast.error(error?.response?.data?.error);
    }
  };

  return (
    <div className="flex items-center justify-center h-screen ">
      <div className="w-full max-w-3xl mx-auto p-8 bg-white border rounded shadow-md">
        <h2 className="text-3xl font-semibold mb-6">Enter Verification Code</h2>
        <form onSubmit={handleSubmit}>
          <div className="mb-6">
            <label
              htmlFor="otp"
              className="block text-gray-700 text-lg font-bold mb-2"
            >
              Verification Code
            </label>
            <input
              type="text"
              id="otp"
              name="otp"
              value={otp}
              onChange={handleChange}
              className="w-full p-4 border rounded focus:outline-none focus:border-blue-500 text-lg"
              placeholder="Enter your verification code"
              required
            />
          </div>
          <button
            type="submit"
            className="w-52 bg-blue-500 text-white px-5 py-3 rounded hover:bg-blue-700 focus:outline-none focus:shadow-outline-blue mx-auto block"
          >
            Verify
          </button>
        </form>
      </div>
    </div>
  );
};

export default VerifyCode;
