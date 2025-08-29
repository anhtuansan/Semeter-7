import { useState, useEffect } from "react";
import { Link } from "react-router-dom";

function EditProduct() {
  const [laptop, setLaptop] = useState({
    name: "",
    price: 0.0,
    picture: null,
    stock_quantity: 0,
    cpu_brand: "",
    ram_capacity: 0,
    storage_capacity: 0,
    gpu_brand: "",
    status: "",
    screen_size: 0.0,
  });

  useEffect(() => {
    const productData = {
      name: "Laptop Example",
      price: 1200.0,
      picture: null,
      stock_quantity: 10,
      cpu_brand: "Intel",
      ram_capacity: 16,
      storage_capacity: 512,
      gpu_brand: "Nvidia",
      status: "presently",
      screen_size: 15.6,
    };
    setLaptop(productData);
  }, []);

  const handleChange = (e) => {
    const value = e.target.type === "file" ? e.target.files[0] : e.target.value;
    setLaptop({ ...laptop, [e.target.name]: value });
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    console.log(laptop);
  };

  return (
    <div>
      <h1 className="text-2xl font-bold mb-4 text-center mt-10">
        Edit Product
      </h1>
      <form
        onSubmit={handleSubmit}
        className="space-y-4 md:w-2/3 lg:w-1/2 mx-auto"
      >
        <input
          name="name"
          value={laptop.name}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="price"
          type="number"
          step="0.01"
          value={laptop.price}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="picture"
          type="file"
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="stock_quantity"
          type="number"
          value={laptop.stock_quantity}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="cpu_brand"
          value={laptop.cpu_brand}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="ram_capacity"
          type="number"
          value={laptop.ram_capacity}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="storage_capacity"
          type="number"
          value={laptop.storage_capacity}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <input
          name="gpu_brand"
          value={laptop.gpu_brand}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <div className="block w-full p-2 border border-gray-300 rounded">
          <label
            htmlFor="status"
            className="block text-sm font-medium text-gray-700"
          >
            Status
          </label>
          <select
            name="status"
            id="status"
            onChange={handleChange}
            value={laptop.status}
            className="w-full mt-1 p-2 border border-gray-300 rounded"
          >
            <option value="">Select Status</option>
            <option value="presently">Presently</option>
            <option value="hidden">Hidden</option>
          </select>
        </div>
        <input
          name="screen_size"
          type="number"
          step="0.1"
          value={laptop.screen_size}
          onChange={handleChange}
          className="block w-full p-2 border border-gray-300 rounded"
        />
        <div className="flex justify-end space-x-4">
          <Link to={"/admin/products"}>
            <button
              type="submit"
              className="w-24 p-2 bg-blue-500 text-white rounded"
            >
              Save
            </button>
          </Link>
          <Link to={"/admin/products"}>
            <button
              type="button"
              className="w-24 p-2 bg-red-500 text-white rounded"
            >
              Cancel
            </button>
          </Link>
        </div>
      </form>
    </div>
  );
}

export default EditProduct;
