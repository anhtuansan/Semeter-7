using Microsoft.AspNetCore.Builder;
using Microsoft.EntityFrameworkCore;
using Nguyễn_Duynh_Nhật_Doanh_NET1712_A03.Models;

namespace Nguyễn_Duynh_Nhật_Doanh_NET1712_A03
{
    public class Program
    {
        public static void Main(string[] args)
        {
            var builder = WebApplication.CreateBuilder(args);

            // Add services to the container.
            builder.Services.AddRazorPages();
          
            //Add session
            //builder.Services.AddControllersWithViews();
            builder.Services.AddSession();
            //builder.Services.AddSingleton<IHttpContextAccessor, HttpContextAccessor>();

            // Connect DB
            //var provider = builder.Services.BuildServiceProvider();
            //var config = provider.GetRequiredService<IConfiguration>();
            var connectionString = builder.Configuration.GetConnectionString("MyCnn") ??
                throw new InvalidOperationException("Connection string 'MyCnn' not found.");
            builder.Services.AddDbContext<FuminiHotelManagementContext>(item =>
                item.UseSqlServer(connectionString));

            //  Bạn cần thêm dòng mã để load cấu hình từ appsettings.json:
            builder.Configuration.AddJsonFile("appsettings.json", optional: false, reloadOnChange: true);


            var app = builder.Build();

           

            // Configure the HTTP request pipeline.
            if (!app.Environment.IsDevelopment())
            {
                app.UseExceptionHandler("/Error");
                // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
                app.UseHsts();
            }

            // Set defaul page
           

            //
            app.UseSession();
            app.UseHttpsRedirection();
            app.UseStaticFiles();

            app.UseRouting();

            app.UseAuthorization();

            app.MapRazorPages();
           
            app.Run();
        }
    }
}
