import { useState, useEffect } from "react";
import { authApi } from "../../service/auth.servive";
import { useNavigate } from "react-router-dom";
import { toast } from "react-toastify";

const ForgotPassword = () => {
  const [email, setEmail] = useState("");
  const nav = useNavigate();

  const accessToken = localStorage.getItem("access_token");

  useEffect(() => {
    if (accessToken) {
      nav("/");
    }
  }, [accessToken, nav]);

  const handleChange = (e) => {
    setEmail(e.target.value);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const result = await authApi.forgot({ email });

      console.log("Verification result:", result);
      toast.success(`Password recovery successful!`);
      nav("/signin");
    } catch (error) {
      toast.error(error?.response?.data?.error.user);
    }
  };

  return (
    <div className="flex items-center justify-center h-screen ">
      <div className="w-full max-w-3xl mx-auto p-8 bg-white border rounded shadow-md">
        <h2 className="text-3xl font-semibold mb-6"> Forgot Password</h2>
        <form onSubmit={handleSubmit}>
          <div className="mb-6">
            <label
              htmlFor="email"
              className="block text-gray-700 text-lg font-bold mb-2"
            >
              Enter your Email
            </label>
            <input
              type="text"
              id="email"
              name="email"
              value={email}
              onChange={handleChange}
              className="w-full p-4 border rounded focus:outline-none focus:border-blue-500 text-lg"
              placeholder="Enter your email"
              required
            />
          </div>
          <button
            type="submit"
            className="w-52 bg-blue-500 text-white px-5 py-3 rounded hover:bg-blue-700 focus:outline-none focus:shadow-outline-blue mx-auto block"
          >
            Send
          </button>
        </form>
      </div>
    </div>
  );
};

export default ForgotPassword;
