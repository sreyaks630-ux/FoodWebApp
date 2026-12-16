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
    public partial class ViewCart1 : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fn_bind();
            }
        }

        public void fn_bind()
        {
            string s = "select Product_tab.Product_Id,Product_tab.Product_Name,Product_tab.Product_Price," +
                "Product_tab.Product_Image,Cart_tab.* from Product_tab join Cart_tab on " +
                "Product_tab.Product_Id=Cart_tab.Product_Id where Cart_tab.User_Id=" + Session["uid"] + " and " +
                "Cart_tab.Cart_Status='1'";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select Product_Id from Cart_tab where User_Id=" + Session["uid"] + " and Cart_Status='1'";
            SqlDataReader dr= ob.Fn_Reader(s);

            List<int> pidlist = new List<int>();
            while(dr.Read())
            {
                pidlist.Add(Convert.ToInt32(dr["Product_Id"]));
            }
            
            foreach(int p in pidlist)
            {
                string z = "select Cart_Quantity,Cart_subtotal from Cart_tab where" +
                    " User_Id=" + Session["uid"] + " and Product_Id=" + p+" and Cart_Status='1'";
                SqlDataReader da = ob.Fn_Reader(z);

                int quan = 0;
                decimal sbtol = 0;
                while(da.Read())
                {
                    quan = Convert.ToInt32(da["Cart_Quantity"]);
                    sbtol = Convert.ToDecimal(da["Cart_Subtotal"]);
                }
                string d = DateTime.Now.ToString("yyyy-MM-dd");
                string a = "insert into Order_tab values(" + Session["uid"] + "," + p + "," +
                    "" + quan + "," + sbtol + ",'order','" + d + "')";

                int f = ob.Fn_NonQuery(a);

                string v = "update Cart_tab set Cart_Status='0' where" +
                    " User_Id=" + Session["uid"] + " and Product_Id=" + p + " and Cart_Status='1'";
                int b = ob.Fn_NonQuery(v);


            }

            string n = "select sum(Order_Subtotal) from Order_tab where User_Id=" + Session["uid"] + " and Order_Status='order'";
            //string n = "select sum(Cart_Subtotal) from Order_tab where User_Id=" + Session["uid"] + " and Cart_Status='order'";
            string m = ob.Fn_Scalar(n);


            decimal grandtotal = Convert.ToDecimal(m);


            string l = DateTime.Now.ToString("yyyy-MM-dd");

            string h = "insert into Bill_tab values(" + Session["uid"] + "," + grandtotal + ",'" + l + "'," +
                "'" + RadioButtonList1.SelectedItem.Text + "',0)";
            int g = ob.Fn_NonQuery(h);
            if (g == 1)
            {
                Response.Redirect("Viewbill.aspx");
            }


        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox quan = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];


            int quantity = Convert.ToInt32(quan.Text);

            string s = "select Product_Price from Product_tab where Product_Id=" + getid + "";
            string d = ob.Fn_Scalar(s);

            decimal price = Convert.ToDecimal(d);
            decimal subtotal = price * quantity;

            string z = "update Cart_tab set Cart_Quantity=" + quantity + ",Cart_Subtotal=" + subtotal + " where " +
                "Product_Id=" + getid + " and Cart_Status='1'";
            int a = ob.Fn_NonQuery(z);

            GridView1.EditIndex = -1;
            fn_bind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            fn_bind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string a = "delete from Cart_tab where Product_Id=" + getid + "";
            int x = ob.Fn_NonQuery(a);
            fn_bind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            fn_bind();
        }
    }

        
    }
