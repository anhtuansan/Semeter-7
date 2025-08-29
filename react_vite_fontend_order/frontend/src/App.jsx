import {
  BrowserRouter as Router,
  Routes,
  Route,
  Outlet,
  Navigate,
} from "react-router-dom";
import Footer from "./components/home/Footer/Footer";
import FooterBottom from "./components/home/Footer/FooterBottom";
import Header from "./components/home/Header/Header";
import HeaderBottom from "./components/home/Header/HeaderBottom";
import SpecialCase from "./components/SpecialCase/SpecialCase";
import About from "./pages/About/About";
import SignIn from "./pages/Account/SignIn";
import SignUp from "./pages/Account/SignUp";
import Cart from "./pages/Cart/Cart";
import Contact from "./pages/Contact/Contact";
import Home from "./pages/Home/Home";
import Journal from "./pages/Journal/Journal";
import Offer from "./pages/Offer/Offer";
import Payment from "./pages/payment/Payment";
import ProductDetails from "./pages/ProductDetails/ProductDetails";
import Shop from "./pages/Shop/Shop";
import SideBar from "./components/admin/sideBar";
import Dashboard from "./components/admin/page/dashboard";
import User from "./components/admin/page/user";
import Product from "./components/admin/page/product";
import Message from "./components/admin/page/message";
import AddProduct from "./components/admin/page/AddProduct";
import EditProduct from "./components/admin/page/EditProduct";
import AddCategory from "./components/admin/page/category/AddCategory";
import Categories from "./components/admin/page/category/Categories";
import EditCategory from "./components/admin/page/category/EditCategory";

import { ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import { useEffect, useState } from "react";
import { useSelector } from "react-redux";

import jwt_decode from "jwt-decode";
import VerifyCode from "./pages/Account/Verify";
import ForgotPassword from "./pages/Account/ForgotPassword";
import Journals from "./components/admin/page/journal/Journals";
import CategoryJournals from "./components/admin/page/cotegoryJournal/CategoriesJournal";
import AddCategoryJournal from "./components/admin/page/cotegoryJournal/AddCategoryJournal";
import EditCategoryJournals from "./components/admin/page/cotegoryJournal/EditCategoryJounal";
import WarrantyProduct from "./components/admin/page/warranty/WarrantyProduct";
import AddWarranty from "./components/admin/page/warranty/AddWarranty";
import EditWarranty from "./components/admin/page/warranty/EditWarranty";
import Supplier from "./components/admin/page/supplier/Supplier";
import AddSupplier from "./components/admin/page/supplier/AddSupplier";
import EditSupplier from "./components/admin/page/supplier/EditSupplier";
import Page404 from "./pages/PageNotFound/PageNotFound";
import Attributes from "./components/admin/page/attribute/Attribute";
import AddAttribute from "./components/admin/page/attribute/AddAttribute";
import EditAttribute from "./components/admin/page/attribute/EditAttribute";
import Order from "./pages/Order/Order";
import Tracking from "./pages/Tracking/Tracking";
import Tracking2 from "./pages/Tracking2/Tracking2";
const Layout = () => {
  return (
    <div>
      <Header />
      <HeaderBottom />
      <SpecialCase />
      <Outlet />
      <Footer />
      <FooterBottom />
    </div>
  );
};

function App() {
  const [store, setStore] = useState({ rule: "guest" });
  const [accessToken, setAccessToken] = useState("");

  // const nav = useNavigate();
  // const auth = useSelector((state) => state.auth);
  let localToken = "";
  useEffect(() => {
    localToken = localStorage.getItem("access_token");
    // console.log(localToken);
  }, []);
  useEffect(() => {
    if (localToken) {
      const decoded = jwt_decode(localToken);
      // console.log(decoded);
      setStore({ rule: decoded.role });
    }
  }, [localToken]);

  console.log(store.rule);
  return (
    <div className="font-bodyFont">
      <Router>
        <Routes>
            <Route path="page404" element={<Page404 />} />
            <Route path="/" element={<Layout />}>
            <Route index element={<Home />} />
            <Route path="shop" element={<Shop />} />
            <Route path="about" element={<About />} />
            <Route path="contact" element={<Contact />} />
            <Route path="journal" element={<Journal />} />
            <Route path="offer" element={<Offer />} />
            <Route path="order" element={<Order />} />
            <Route path="tracking" element={<Tracking />} />
            <Route path="tracking2" element={<Tracking2 />} />
            <Route path="product/:_id" element={<ProductDetails />} />
            <Route path="cart" element={<Cart />} />
            <Route path="paymentgateway" element={<Payment />} />
          </Route>
          <Route path="signup" element={<SignUp />} />
          <Route path="signin" element={<SignIn setStore={setStore} />} />
          <Route path="verify" element={<VerifyCode />} />
          <Route path="forgot" element={<ForgotPassword />} />
          {/* <Route path="*" element={ <Navigate to="/404" replace />} /> */}
          {store.rule === "guest" ||
            (store.rule === "user" && (
              <Route path="admin/*" element={<Navigate to="/page404" />} />
            ))}
          {store.rule === "admin" && (
            <Route path="/admin" element={<SideBar />}>
              <Route path="dashboard" index element={<Dashboard />} />
              <Route path="users" element={<User />} />
              <Route path="products" element={<Product />} />
              <Route path="categories" element={<Categories />} />
              <Route path="messages" element={<Message />} />
              <Route path="add-product" element={<AddProduct />} />
              <Route path="edit-product" element={<EditProduct />} />

              <Route path="add-category" element={<AddCategory />} />
              <Route
                path="edit-category/:categoryId"
                element={<EditCategory />}
              />

              <Route path="attributes" element={<Attributes />} />
              <Route path="add-attribute" element={<AddAttribute />} />
              <Route
                path="edit-attribute/:attributeId"
                element={<EditAttribute />}
              />

              <Route path="warranty" element={<WarrantyProduct />} />
              <Route path="add-warranty" element={<AddWarranty />} />
              <Route
                path="edit-warranty/:warrantyId"
                element={<EditWarranty />}
              />

              <Route path="supplier" element={<Supplier />} />
              <Route path="add-supplier" element={<AddSupplier />} />
              <Route
                path="edit-supplier/:supplierId"
                element={<EditSupplier />}
              />

              <Route path="categoryJournal" element={<CategoryJournals />} />
              <Route
                path="add-categoryJournal"
                element={<AddCategoryJournal />}
              />
              <Route
                path="edit-categoryJournal/:categoryId"
                element={<EditCategoryJournals />}
              />

              <Route path="journals" element={<Journals />} />
            </Route>
          )}
        </Routes>
      </Router>
      {/* {store.rule === "admin" && (
        <Router>
          <Routes>
            <Route path="/admin" element={<SideBar />}>
              <Route path="dashboard" index element={<Dashboard />} />
              <Route path="users" element={<User />} />
              <Route path="products" element={<Product />} />
              <Route path="categories" element={<Categories />} />
              <Route path="messages" element={<Message />} />
              <Route path="add-product" element={<AddProduct />} />
              <Route path="edit-product" element={<EditProduct />} />
              <Route path="add-category" element={<AddCategory />} />
              <Route
                path="edit-category/:categoryId"
                element={<EditCategory />}
              />
              <Route path="categoryJournal" element={<CategoryJournals />} />
              <Route path="add-categoryJournal" element={<AddCategoryJournal />} />
              <Route path="edit-categoryJournal/:categoryId" element={<EditCategoryJournals />} />

              <Route path="journals" element={<Journals />} />
            </Route>
          </Routes>
        </Router>
      )} */}

      <ToastContainer
        position="top-right"
        autoClose={5000}
        hideProgressBar={false}
        newestOnTop={false}
        closeOnClick
        rtl={false}
        pauseOnFocusLoss
        draggable
        pauseOnHover
        theme="light"
      />
    </div>
  );
}

export default App;
