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
    public partial class ViewOneProduct : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                string s = "select * from Product_tab where Product_Id="+ Session["Product_Id"] + "";
                SqlDataReader dr = ob.Fn_Reader(s);
                while(dr.Read())
                {
                    Image1.ImageUrl = dr["Product_Image"].ToString();
                    lblName.Text = dr["Product_Name"].ToString();
                    lblPrice.Text = dr["Product_Price"].ToString();
                    lblDescription.Text = dr["Product_Description"].ToString();
                    Session["Product_Stock"] = dr["Product_Stock"].ToString();

                    int total_stock= Convert.ToInt32(Session["Product_Stock"]);
                    for(int i=1; i<=total_stock; i++)
                    {
                        //DropDownList1.Items.Insert(0, "--select--");
                        DropDownList1.Items.Add(i.ToString());
                    }
                }
            }
        }

        protected void btnAddCart_Click(object sender, EventArgs e)
        {
            decimal price = Convert.ToDecimal(lblPrice.Text);
            int quantity = Convert.ToInt32(DropDownList1.SelectedValue);
            decimal subtotal = price * quantity;

            string date = DateTime.Now.ToString("yyyy-MM-dd");

            string ins = "insert into Cart_tab values("+Session["uid"]+","+Session["Product_Id"]+","+DropDownList1.SelectedItem.Value+",'"+date+"','1',"+subtotal+")";
            int i =   ob.Fn_NonQuery(ins);
            //if(i==1)
            //{
            //    Response.Redirect("AddToCart.aspx");
            //}
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }

        protected void btnViewCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewCart1.aspx");
        }
    }
}