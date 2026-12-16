using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace FoodWebApp
{
    public partial class ViewBill : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {



           string str="SELECT dbo.User_Reg_tab.Name, dbo.User_Reg_tab.User_Email, " +
                "dbo.User_Reg_tab.User_Phone, dbo.Product_tab.Product_Name, " +
                "dbo.Product_tab.Product_Image, dbo.Product_tab.Product_Price," +
                " dbo.Order_tab.Order_Quantity, dbo.Order_tab.Order_Subtotal," +
                "" +
                " dbo.Bill_tab.Bill_Date, dbo.Bill_tab.Payement_Mode, dbo.Bill_tab.Grand_Total" +
                " FROM  dbo.User_Reg_tab INNER JOIN dbo.Order_tab" +
                " ON dbo.User_Reg_tab.User_Id = dbo.Order_tab.User_Id INNER JOIN dbo.Bill_tab " +
                "ON dbo.Order_tab.User_Id = dbo.Bill_tab.User_Id INNER JOIN dbo.Product_tab" +
                " ON dbo.Order_tab.Product_Id = dbo.Product_tab.Product_Id " +
                "where[dbo].[User_Reg_tab].User_Id = "+Session["uid"]+" " +
                "and[dbo].[Order_tab].Order_Status = 'order' and[dbo].[Bill_tab].Bill_Status = 0";








            //string str = "SELECT dbo.User_Reg_tab.Name, dbo.User_Reg_tab.User_Email, dbo.User_Reg_tab.User_Phone, dbo.Product_tab.Product_Name, dbo.Product_tab.Product_Image, dbo.Product_tab.Product_Price, dbo.Order_tab.Order_Subtotal, dbo.Order_tab.Order_Quantity, dbo.Bill_tab.Bill_Date, dbo.Bill_tab.Payement_Mode, dbo.Bill_tab.Grand_Total FROM dbo.User_Reg_tab INNER JOIN dbo.Order_tab ON dbo.User_Reg_tab.User_Id = dbo.Order_tab.User_Id INNER JOIN INNER JOIN dbo.Bill_tab ON dbo.Order_tab.Bill_Id = dbo.Bill_tab.Bill_Id INNER JOIN dbo.Product_tab ON dbo.Order_tab.Product_Id = dbo.Product_tab.Product_Id where dbo.User_Reg_tab.User_Id="+Session["uid"]+"";
            SqlDataReader dr = ob.Fn_Reader(str);
            while(dr.Read())
            {
                lblname.Text = dr["Name"].ToString();
                lblemail.Text = dr["User_Email"].ToString();
                lblphone.Text = dr["User_Phone"].ToString();
                lbldate.Text =Convert.ToDateTime( dr["Bill_Date"]).ToString("dd-MM-yyyy");
                lblsubtot.Text = dr["Grand_Total"].ToString();
                lblpayment.Text = dr["Payement_Mode"].ToString();
            }
            DataSet ds = ob.Fn_Adapter_Dataset(str);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddAccDetails.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("payment.aspx");
        }
    }
}