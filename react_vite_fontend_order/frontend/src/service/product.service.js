import axiosClient from "./axiosClient";

const getToken = () => localStorage.getItem("access_token");

export const productApi = {
  

  createProduct: function (body) {
    const token = getToken();
    // const headers = token ? { Authorization: `Bearer ${token}` } : {};
    const headers = {
      Authorization: `Bearer ${token}`,
      'Content-Type': 'multipart/form-data'
    };
    const url = "/admin/product/";
    const config = { headers };
    return axiosClient.post(url, body, config);
  },

};
