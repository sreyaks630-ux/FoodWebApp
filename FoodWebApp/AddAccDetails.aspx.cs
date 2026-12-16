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
    public partial class AddAccDetails : System.Web.UI.Page
    { ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "insert into Account_tab values(" + Session["uid"] + "," +
                "'" + TextBox1.Text + "','" + DropDownList1.SelectedItem.Text + "'," +
                "'" + TextBox2.Text + "', '"+ TextBox3.Text +"' )";
            int a = ob.Fn_NonQuery(s);
            //Label7.Visible = true;
            //Label7.Text = "successfully added";
            Response.Redirect("Payment.aspx");
        }

        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {
            string str = "select count(Account_Id) from Account_tab " +
                "where Account_Number='" + TextBox2.Text + "'";
            string a = ob.Fn_Scalar(str);
            int b = Convert.ToInt32(a);
            if(b>0)
            {
                Label6.Visible = true;
                Label6.Text = "choose another number";
            }
            else
            {
                Label6.Visible = false;
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("Payment.aspx");
        }
    }
}