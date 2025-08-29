import { useEffect, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { warrantyApi } from "../../../service/warranty.service";
import { supplierApi } from "../../../service/supplier.service";
import { categoryApi } from "../../../service/category.service";
import { productApi } from "../../../service/product.service";
import { toast } from "react-toastify";

function AddProduct() {
  const [files, setFiles] = useState([]);
  const [warranties, setWarranties] = useState([]);
  const [suppliers, setSuppliers] = useState([]);
  const [categories, setCategories] = useState([]);
  const nav = useNavigate()
  const initialState = {
    name: "",
    description: "",
    price: 0.0,
    stockQuantity: 0,
    cpuBrand: "",
    ramCapacity: 0,
    storageCapacity: 0,
    gpuBrand: "",
    screenSize: 0.0,
    warrantyId: "",
    supplierId: "",
    categoryId: "",
    images: [],
  };
  useEffect(() => {
    const fetchData = async () => {
      try {
        // Sử dụng Promise.all để chờ tất cả các cuộc gọi hoàn thành trước khi cập nhật state
        const [warrantyResponse, supplierResponse, categoryResponse] = await Promise.all([
          warrantyApi.getWarranty(),
          supplierApi.getSupplier(),
          categoryApi.getCategory()
        ]);

        // Cập nhật state cho mỗi loại dữ liệu
        setWarranties(warrantyResponse.data);
        setSuppliers(supplierResponse.data);
        setCategories(categoryResponse.data);
      } catch (error) {
        console.error("Error fetching data:", error);
      }
    };

    fetchData();
  }, []);

  // console.log(categories[0].name+ " " + warranties[0]?.name+ " " + suppliers[0]?.name);
  const [laptop, setLaptop] = useState(initialState);
  useEffect(() => {
    if (warranties.length > 0) {
      setLaptop((prevState) => ({
        ...prevState,
        warrantyId: warranties[0]?._id,
        supplierId: suppliers[0]?._id,
        categoryId: categories[0]?._id
      }));
    }
  }, [warranties]);

  const handleChange = (e) => {
    // const value = e.target.type === "file" ? e.target.files : e.target.value;
    // setLaptop({ ...laptop, [e.target.name]: value });
    // if (e.target.type === "file") {
    //   const selectedFiles = Array.from(e.target.files);
    //   setFiles([...selectedFiles]);
    // }

    const { name, value, files } = e.target;

    if (name === 'images') {
      const imageFiles = Array.from(files);
      setLaptop({ ...laptop, [name]: imageFiles });
      const selectedFiles = Array.from(e.target.files);
      setFiles([...selectedFiles]);
    } else {
      setLaptop({ ...laptop, [name]: value });
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    console.log(laptop);
    try {
      const formData = new FormData();

      // Thêm các tệp hình ảnh đã chọn vào FormData
      laptop.images.forEach((imageFile, index) => {
        formData.append('images', imageFile, `images.${index}`);
      });

      // Thêm các trường dữ liệu khác vào FormData
      for (const key in laptop) {
        if (key !== 'images') {
          formData.append(key, laptop[key]);
        }
      }
      toast.info("Creating a new product will take a few seconds !!!");

      const response = await productApi.createProduct(formData);
      toast.success("Add New Product Successfully!!!");
      nav("/admin/products");

      console.log("API Response:", response.data);
    } catch (error) {
      console.error("Error creating warranty:", error);
      toast.error(error?.response?.data?.error);
    }
  };
  return (
    <div>

      <h1 className="text-2xl font-bold mb-4 text-center mt-10">
        Add New Product
      </h1>
      <form
        onSubmit={handleSubmit}
        className="space-y-4 md:w-2/3 lg:w-1/2 mx-auto"
      >
        <input
          name="name"
          placeholder="Product Name"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <textarea
          name="description"
          onChange={handleChange}
          placeholder="Description"
          className="block w-full p-2 border border-gray-300 rounded"

        ></textarea>
        <input
          name="price"
          type="number"
          step="0.01"
          placeholder="Price"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />

        <div className="flex">
          <input
            name="stockQuantity"
            type="number"
            placeholder="Stock Quantity"
            onChange={handleChange}
            className="block w-full p-2 border border-gray-300 rounded"
          />
          <input
            name="cpuBrand"
            placeholder="CPU"
            onChange={handleChange}
            className="block w-full p-2 border border-gray-300 rounded"
          />
          <input
            name="ramCapacity"
            type="number"
            placeholder="RAM"
            onChange={handleChange}
            className="block w-full p-2 border border-gray-300 rounded"
          />
          <input
            name="storageCapacity"
            type="number"
            placeholder="Storage"
            onChange={handleChange}
            className="block w-full p-2 border border-gray-300 rounded"
          />
        </div>

        <input
          name="gpuBrand"
          placeholder="GPU"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <div className="flex">
          <div className="block w-full p-2 border border-gray-300 rounded">
            <label
              htmlFor="WarrantyProduct"
              className="block text-sm font-medium text-gray-700"
            >
              Warranty
            </label>
            <select
              name="warrantyId"
              id="warrantyId"
              onChange={handleChange}
              value={laptop.status}
              className="w-full mt-1 p-2 border border-gray-300 rounded"
            >
              {warranties.map((warranty) =>
                <option
                  key={warranty._id} value={warranty._id}>{new Date(warranty.validUntil).toLocaleDateString("en-US")}</option>
              )}

            </select>
          </div>
          <div className="block w-full p-2 border border-gray-300 rounded">
            <label
              htmlFor="Supplier"
              className="block text-sm font-medium text-gray-700"
            >
              Supplier
            </label>
            <select
              name="supplierId"
              id="supplierId"
              onChange={handleChange}
              value={laptop.status}
              className="w-full mt-1 p-2 border border-gray-300 rounded"
            >
              {suppliers.map((supplier) =>
                <option
                  key={supplier._id} value={supplier._id}>{supplier.name}</option>
              )}

            </select>
          </div>
          <div className="block w-full p-2 border border-gray-300 rounded">
            <label
              htmlFor="Categories"
              className="block text-sm font-medium text-gray-700"
            >
              Category
            </label>
            <select
              name="categoryId"
              id="categoryId"
              onChange={handleChange}
              value={laptop.status}
              className="w-full mt-1 p-2 border border-gray-300 rounded"
            >
              {categories.map((category) =>
                <option
                  key={category._id} value={category._id}>{category.name}</option>
              )}

            </select>
          </div>
        </div>
        <input
          name="screenSize"
          type="number"
          step="0.1"
          placeholder="Screen Size"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="images"
          type="file"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
          multiple
        />
        <div className=" flex gap-3 h-16 w-full">
          {files.map((file, index) => (
            <img className="" key={index} src={URL.createObjectURL(file)} alt={`Preview ${index}`} />
          ))}
        </div>
        <div className="flex flex-col items-center md:flex-row md:justify-end space-y-2 md:space-y-0 mt-4">
          <Link to="/admin/products">
            <button
              onClick={handleSubmit}
              className="w-full md:w-24 p-2 bg-blue-500 text-white rounded mr-3"
            >
              Add
            </button>
          </Link>
          <button
            type="reset"
            className="w-full md:w-24 p-2 bg-yellow-500 text-white rounded mr-3"
          >
            Reset
          </button>
          <Link to="/admin/products">
            <button
              type="button"
              className="w-full md:w-24 p-2 bg-red-500 text-white rounded"
            >
              Cancel
            </button>
          </Link>
        </div>
      </form>
    </div>
  );
}

export default AddProduct;
