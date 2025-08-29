
import {
    Chart as ChartJS,
    CategoryScale,
    LinearScale,
    BarElement,
    Title,
    Tooltip,
    Legend,
} from "chart.js";
import { Bar } from "react-chartjs-2";
import { FaCartPlus, FaGavel, FaIdCard, FaMoneyBill, FaMoneyBillWave, FaStar } from "react-icons/fa";
import { Link } from 'react-router-dom';
ChartJS.register(
    CategoryScale,
    LinearScale,
    BarElement,
    Title,
    Tooltip,
    Legend
);
const Dashboard = () => {
    const date = 31;
    const labels = Array(date)
        .fill(1)
        .map((_, index) => index + 1);
    const options = {
        responsive: true,
        plugins: {
            legend: {
                position: "top",
            },
            title: {
                display: true,
                text: "Static",
            },
        },
    };
    const data = {
        labels,
        datasets: [
            {
                label: "User",
                data: [
                    200, 100, 300, 400, 200, 100, 500, 20, 40,
                ],
                backgroundColor: "rgba(53, 162, 235, 0.5)",
            },
            {
                label: "Revenue",
                data: [
                    200, 20, 300, 400, 40, 100, 100, 20, 40,
                ],
                backgroundColor: "rgba(53, 162, 235, 1)",
            },
        ],
    };
    return (
        <>
            <div className="grid grid-cols-1 gap-4 mt-5 md:grid-cols-2 md:gap-6 xl:grid-cols-4 2xl:gap-7.5">
                <div
                    className="rounded-3xl border border-stroke bg-white py-6 px-7.5 shadow-default dark:border-strokedark dark:bg-boxdark">

                    <div className="mt-4 ml-1 flex items-end justify-between">
                        <div>
                            <h4 className="text-title-md font-bold text-black dark:text-white">
                                $3.456K
                            </h4>
                            <span className="text-sm font-medium">Total order</span>
                        </div>

                        <span className="flex mr-3 items-center gap-1 text-sm font-medium text-meta-3">
                            <FaCartPlus className="w-5 h-5"/>

                        </span>
                    </div>
                </div>
                <div
                    className="rounded-3xl border border-stroke bg-white py-6 px-7.5 shadow-default dark:border-strokedark dark:bg-boxdark">

                    <div className="mt-4 ml-1 flex items-end justify-between">
                        <div>
                            <h4 className="text-title-md font-bold text-black dark:text-white">
                                $45,2K
                            </h4>
                            <span className="text-sm font-medium">Total Profit</span>
                        </div>

                        <span className="flex mr-3 items-center gap-1 text-sm font-medium text-meta-3">
                            <FaMoneyBillWave className="w-5 h-5"/>

                        </span>
                    </div>
                </div>
                <div
                    className="rounded-3xl border border-stroke bg-white py-6 px-7.5 shadow-default dark:border-strokedark dark:bg-boxdark">


                    <div className="mt-4 ml-1 flex items-end justify-between">
                        <div>
                            <h4 className="text-title-md font-bold text-black dark:text-white">
                                2.450
                            </h4>
                            <span className="text-sm font-medium">Total Product</span>
                        </div>

                        <span className="flex mr-3 items-center gap-1 text-sm font-medium text-meta-3">
                            <FaGavel className="w-5 h-5"/>

                        </span>
                    </div>
                </div>

                <div
                    className="rounded-3xl border border-stroke bg-white py-6 px-7.5 shadow-default dark:border-strokedark dark:bg-boxdark">


                    <div className="mt-4 ml-1 flex items-end justify-between">
                        <div>
                            <h4 className="text-title-md font-bold text-black dark:text-white">
                                2.154
                            </h4>
                            <span className="text-sm font-medium">Total Rating</span>
                        </div>

                        <span className="flex mr-3 items-center gap-1 text-sm font-medium text-meta-3">
                            <FaStar className="w-5 h-5"/>

                        </span>
                    </div>
                </div>
            </div>
            <div className="mt-6">
                <Bar options={options} data={data} />
            </div>
            <div className="mt-6">
                <Bar options={options} data={data} />
            </div>
        </>
    )
}

export default Dashboard