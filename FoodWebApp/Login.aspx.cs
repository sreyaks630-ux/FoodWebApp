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
    public partial class Login : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string str1 = "select count(Reg_Id) from Login_tab where Username='"+txtUsername.Text+"' and Password='"+txtPassword.Text+"'";
            string s1 = ob.Fn_Scalar(str1);
            if(s1=="1")
            {
                string str2 = "select Reg_Id from Login_tab where Username='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                string s2 = ob.Fn_Scalar(str2);
                Session["uid"] = s2;

                string str3 = "select Log_type from Login_tab where Username='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                string role = ob.Fn_Scalar(str3);
                if(role=="admin")
                {
                    Response.Redirect("AdminProfile.aspx");
                }
                else if(role=="user")
                {
                    string a = "select User_Status from User_Reg_tab where User_Id =" + Session["uid"] + "";
                    string b = ob.Fn_Scalar(a);
                    if(b=="active")
                    {
                        Response.Redirect("UserProfile.aspx");
                    }
                    else
                    {
                        Label1.Visible = true;
                        Label1.Text = "Your account ia Blocked";
                    }

                    Response.Redirect("UserProfile.aspx");
                }
            }
        }
    }
}