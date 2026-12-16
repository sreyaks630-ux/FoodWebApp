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
    public partial class UserFeedback : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string da = DateTime.Now.ToString("yyyy-MM-dd");

            string s = "insert into Feedback_tab values("+Session["uid"]+","+TextBox1.Text+"," +
                "'"+TextBox2.Text+"','NULL','active','"+da+"')";
            int i = ob.Fn_NonQuery(s);
            if(i==1)
            {
                Label3.Visible = true;
                Label3.Text = "Feeback send Successfully";
            }
        }
    }
}