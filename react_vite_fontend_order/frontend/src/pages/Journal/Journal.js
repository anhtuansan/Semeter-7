import React, { useEffect, useState } from "react";
import { Link, useLocation } from "react-router-dom";
import Breadcrumbs from "../../components/pageProps/Breadcrumbs";

const Journal = () => {
  const location = useLocation();
  const [prevLocation, setPrevLocation] = useState("");
  useEffect(() => {
    setPrevLocation(location.state.data);
  }, [location]);

  const laptops = [
    {
      name: "1. Lenovo Ideapad Gaming 3",
      description:
        "Lenovo IdeaPad Gaming 3 2023 có kiểu dáng khá đơn giản, không quá hầm hố nhưng vẫn làm nổi bật lên vẻ đẹp mạnh mẽ, cứng cáp mà một chiếc laptop gaming cần có. Viền màn hình IdeaPad Gaming 3 2023 cũng được thiết kế mỏng đáng kể, máy có trọng lượng khá nhẹ, không quá nặng nề so với nhiều sản phẩm laptop gaming khác trên thị trường.",
      img: "https://phucanhcdn.com/media/product/43544_ideapad_gaming_3_black__1_.jpg",
      end: "Lenovo Ideapad Gaming 3 2023 với bộ nhớ Ram 8GB DDR5 Bus 4800Mhz (cùng 1 khe Ram chờ) đem lại khả năng xử lý đa nhiệm và chơi game cường độ cao một cách mượt mà khi trải nghiệm các tựa game nặng về đồ họa và các ứng dụng chỉnh sửa video, cũng như nhiều chương trình và tab trình duyệt cùng một lúc. Ngoài ra, Laptop Lenovo Ideapad Gaming 3 2023 còn được trang bị thêm ổ cứng 512GB PCIe NVMe M.2 SSD cho truyền tải ứng dụng dữ liệu ổn định, thao tác mượt mà, lưu trữ thông tin tốt, không gây tiếng ồn, giảm sản sinh nhiệt và tiêu thụ năng lượng trên pin.",
    },
    {
      name: "2. HP Victus 2023",
      description:
        "HP Victus 15 2023 15-fb1013dx được thiết kế tinh tế, phần cứng hoàn thiện tuyệt vời, cấu hình hấp dẫn cùng mức giá chỉ ở ngưỡng tầm trung; HP Victus 15 sẽ phù hợp với game thủ, người làm multimedia,… với hầu bao vừa phải nhưng vẫn muốn có được trải nghiệm sát nhất có thể so với các sản phẩm cao cấp. ",
      img: "https://laptopaz.vn/media/product/2841_hp_victus_2023_15_fa1093dx_laptopaz_4.jpg",
      end: "Không khó khi người dùng có thể nhận thấy rằng với một thiết kế bề ngoài hoàn mỹ thì đi cùng đó là một hiệu năng đáng gờm được trang bị trên chiếc HP Victus 15 2023. Với việc được trang bị con chip CPU Ryzen 5 - 7535HS, đi cùng 8GB DDR5 4800MHz (hỗ trợ nâng cấp lên tới 64GB) và 512GB SSD NVMe PCIe đem đến hiệu năng ổn định và bộ nhớ lưu trữ thoải mái, cho người dùng nguồn sức mạnh tuyệt đối đến từ HP Victus 15 2023. ",
    },
    {
      name: "3. MSI Thin GF63",
      description:
        "MSI Gaming GF63 được thiết kế với đặc điểm mỏng nhẹ nổi bật, kích thước của máy là 359 x 254 x 21.5 mm. Điều này tạo ra một tổng thể gọn gàng và tinh tế, không giống các mẫu laptop gaming khác, thường có thiết kế mạnh mẽ và hầm hố hơn",
      img: "https://images.fpt.shop/unsafe/fit-in/585x390/filters:quality(5):fill(white)/fptshop.com.vn/Uploads/Originals/2021/8/7/637639340541330187_msi-gaming-gf63-den-1.jpg",
      end: "Không chỉ dừng lại ở đó, Laptop GF63 còn được trang bị Card đồ họa VGA Nvidia Geforce RTX 2050 4GB GDDR6 sở hữu khả năng xử lý đồ họa tuyệt vời, giúp bạn sáng tạo và thiết kế 2D, 3D một cách mượt mà hơn. Đặc biệt, hiệu năng của card đồ họa này cũng cho phép bạn trải nghiệm các game hot hiện nay một cách ấn tượng",
    },
    {
      name: "4. Acer Nitro 5",
      description:
        "Về mặt thiết kế, vừa nhìn là chúng ta có thể nhận ra Acer Nitro 5 thay đổi 180* so với đàn anh của nó. Mặt A của máy giờ đây được tô điểm bằng các đường họa tiết đa sắc, giúp máy trở nên nổi bật giữa đám đông. Phong cách tối giản nhưng lại vô cùng tinh tế, hiện đại. ",
      img: "https://gamalaptop.vn/wp-content/uploads/2021/09/Acer-Nitro-5-2020-i5-10300H-GTX-1650-01.jpg",
      end: "Acer Nitro 5 AN515-58 là lựa chọn tuyệt vời cho mọi tựa game nặng hiện nay. Chiếc laptop gaming này được trang bị bộ vi xử lý mới nhất, sản xuất trên kiến trúc Intel Alder Lake với các lõi P hỗ trợ siêu phân luồng còn hiệu suất lõi E tương tự như các lõi Skylake thế hệ trước. Kiến trúc mới này giúp tăng hiệu suất sử dụng, xử lý mọi tác vụ đơn nhân và đa nhân cực khỏe.",
    },
  ];

  return (
    <div className="max-w-container mx-auto px-4">
      <Breadcrumbs title="Journals" prevLocation={prevLocation} />
      <div className="pb-10 text-center">
        <h1 className="text-2xl md:text-3xl lg:text-4xl font-bold mb-5">
          Top 4 Laptop Gaming Giá Rẻ Đáng Mua 2024
        </h1>
        <p className="text-sm md:text-base lg:text-lg mb-5">
          Năm 2023 vô cùng biến động của thị trường công nghệ sắp kết thúc để
          đón chào một năm 2024 mới mẻ hơn, đáng mong chờ hơn. Trong năm 2023
          vừa qua, chúng ta đã được chứng kiến rất nhiều các sản phẩm công nghệ
          nói chung cũng như Laptop nói riêng đến từ các hãng công nghệ lớn.
          Cuộc chiến của các ông lớn này đã mang tới cho người dùng rất nhiều sự
          lựa chọn sản phẩm, bên cạnh đó là mức giá cực tốt. Thời điểm hiện tại,
          hãy cùng Nebula nhìn lại những mẫu sản phẩm Laptop Gaming giá rẻ HOT
          nhất thời gian qua cũng như đáng mua nhất thời thời điểm đầu năm 2024
          nhé.
        </p>
        <img
          className="w-full md:w-4/5 lg:w-3/5 mx-auto mb-5"
          src="https://laptopaz.vn/media/news/2712_Top4LaptopGamingdangmuadaunam2024.jpg"
          alt="laptop"
        />
        {laptops.map((laptop, index) => (
          <div key={index} className="mb-8">
            <h2 className="text-xl md:text-2xl lg:text-3xl font-bold mb-5 text-sky-500	 text-left">
              {laptop.name}
            </h2>
            <p className="text-sm md:text-base lg:text-lg mb-5">
              {laptop.description}
            </p>
            <img
              className="w-full md:w-2/3 lg:w-1/2 h-auto mx-auto mb-5 rounded"
              src={laptop.img}
              alt={laptop.name}
            />
            <p className="text-sm md:text-base lg:text-lg mb-6">{laptop.end}</p>
          </div>
        ))}
        <p className="text-sm md:text-base lg:text-lg mb-8">
          Trên đây là 4 chiếc Laptop Gaming giá rẻ đáng mua nhất thời điểm đầu
          năm 2024. Mong rằng khi tham khảo qua bài viết này, sẽ giúp mọi người
          lựa chọn được sản phẩm mà mình ưng ý nhất.{" "}
        </p>
        <Link to="/shop">
          <button className="w-52 h-10 bg-primeColor text-white hover:bg-black duration-300">
            Continue Shopping
          </button>
        </Link>
      </div>
    </div>
  );
};

export default Journal;
