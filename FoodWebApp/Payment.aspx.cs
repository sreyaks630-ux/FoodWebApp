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
    public partial class Payment : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            checkbal.ServiceClient ob = new checkbal.ServiceClient();
            int uid = Convert.ToInt32(Session["uid"]);
            decimal bal = ob.checkbal(TextBox1.Text, uid);
            Label1.Text = bal.ToString();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string a = "select sum(Grand_Total) from Bill_tab where User_Id=" + Session["uid"] + " " +
                "and Bill_Status=0";
            string b = ob.Fn_Scalar(a);
            decimal total = Convert.ToDecimal(b);
            int uid = Convert.ToInt32(Session["uid"]);
            checkbal.ServiceClient ob1 = new checkbal.ServiceClient();
            decimal newbalance = ob1.payamount(TextBox1.Text, total, uid);

            Label2.Text = newbalance.ToString();

            string s = "select Product_Id from Order_tab where User_Id=" + Session["uid"] + " " +
                "and Order_Status='order'";
            SqlDataReader dr = ob.Fn_Reader(s);

            List<int> pidlist = new List<int>();
            while (dr.Read())
            {
                pidlist.Add(Convert.ToInt32(dr["Product_Id"]));
            }

            foreach (int p in pidlist)
            {
                string z = "select Order_Quantity from Order_tab where User_Id=" + Session["uid"] + " " +
                    "and Product_Id=" + p + " and Order_Status='order'";
                SqlDataReader da = ob.Fn_Reader(z);

                int quan = 0;

                while (da.Read())
                {
                    quan = Convert.ToInt32(da["Order_Quantity"]);

                }

                string d = "select Product_Stock from Product_tab where Product_Id=" + p + "";
                SqlDataReader dd = ob.Fn_Reader(d);
                int stock = 0;
                while (dd.Read())
                {
                    stock = Convert.ToInt32(dd["Product_Stock"]);

                }

                int newstock = stock - quan;


                string v = "update Order_tab set Order_Status='paid' where User_Id=" + Session["uid"] + " " +
                    "and Product_Id=" + p + " and Order_Status='order'";
                int ba = ob.Fn_NonQuery(v);

                string n = "update Product_tab set Product_Stock=" + newstock + " where Product_Id=" + p + " ";
                int na = ob.Fn_NonQuery(n);


            }

            string m = "update Bill_tab set Bill_Status=1 where User_Id=" + Session["uid"] + " and Bill_Status=0";
            int ma = ob.Fn_NonQuery(m);

            if (ma == 1)
            {
                Label2.Visible = true;
                Label2.Text = "successfully order placed";
            }

        }
    }
    }
