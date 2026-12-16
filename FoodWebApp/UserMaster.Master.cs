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
    public partial class UserMaster : System.Web.UI.MasterPage
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] != null)
            {
                string id = Session["uid"].ToString();

                string query = "select Name from User_Reg_tab where User_Id=" + id;

                string username = ob.Fn_Scalar(query);

                lblUserName.Text = "Welcome, " + username + "!";
            }
            else
            {
                Response.Redirect("~/Login.aspx");
            }
        }
    }
}