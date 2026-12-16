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
    public partial class ViewCart : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Fn_GridBind();
            }
        }

        public void Fn_GridBind()
        {
            string s = "select Product_tab.Product_Id,Product_tab.Product_Name,Product_tab.Product_Price,Product_tab.Product_Image,Cart_tab.* from Product_tab join Cart_tab on Product_tab.Product_Id = Cart_tab.Product_Id where Cart_tab.User_Id ="+ Session["uid"] + " and Cart_tab.Cart_status=0";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from Cart_tab where Product_Id=" + getid + "";
            int a = ob.Fn_NonQuery(del);
            Fn_GridBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Fn_GridBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox quan = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];

            int quantity = Convert.ToInt32(quan.Text);

            string str = "select Product_Price from Product_tab where Product_Id="+getid+" ";

            string b = ob.Fn_Scalar(str);

            decimal price = Convert.ToDecimal(b);

            decimal subtotal = price * quantity;

            string updt = "update Cart_tab set Cart_Quantity="+quantity+" , Cart_Subtotal="+subtotal+" where Product_Id="+getid+" and Cart_Status='1'";

            int a = ob.Fn_NonQuery(updt);
            GridView1.EditIndex = -1;
            Fn_GridBind();

        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Fn_GridBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {


            string s = "select Product_Id from Cart_tab where User_Id = " + Session["uid"] + " and Cart_Status='1'";
            SqlDataReader dr1 = ob.Fn_Reader(s);

            List<int> pidlist = new List<int>();

            while(dr1.Read())
            {
                pidlist.Add(Convert.ToInt32(dr1["Product_Id"]));   //add product id to list

            }

            foreach(int item in pidlist)
            {
                string z = "select Cart_Quantity,Cart_Subtotal from Cart_tab where Product_Id=" +item+ " and Cart_Status='1'";
                SqlDataReader dr2 = ob.Fn_Reader(z);

                int qua = 0;
                decimal subtotal = 0;

                while(dr2.Read())
                {
                    qua = Convert.ToInt32(dr2["Cart_Quantity"]);
                    subtotal = Convert.ToDecimal(dr2["Cart_Subtotal"]);
                }

                string d = DateTime.Now.ToString("yyyy-MM-dd");

                string instr = "insert into Order_tab values(" + Session["uid"] + "," + item + "," + qua + "," + subtotal + ",'order','" + d + "')";

                int f = ob.Fn_NonQuery(instr);

                string updstr = "update Cart_tab set Cart_Status='0' where User_Id=" + Session["uid"] + " and Product_Id=" + item + " and Cart_Status='1'";
                ob.Fn_NonQuery(updstr);



                string grandtotal = "select sum(Order_Subtotal) from Order_tab where User_Id="+Session["uid"]+" and Order_Status='order'";
                string m = ob.Fn_Scalar(grandtotal);

                decimal gtotal = Convert.ToDecimal(m);

                string da = DateTime.Now.ToString("yyyy-MM-dd");

                string insbill = "insert into Bill_tab values("+Session["uid"]+","+gtotal+",'"+da+"','"+RadioButtonList1.SelectedItem.Text+"',0)";
                int j = ob.Fn_NonQuery(insbill);
                if(j==1)
                {
                    Response.Redirect("ViewBill.aspx");
                }


            }
        }
    }
}