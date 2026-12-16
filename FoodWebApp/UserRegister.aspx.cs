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
    public partial class Register : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string path = "~/photos/"+ FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(path));

            string s = "select max(Reg_Id) from Login_tab";
            string maxregid = ob.Fn_Scalar(s);
            int regid = 0;
            if(maxregid=="")
            {
                regid = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxregid);
                regid = newregid + 1;
            }

            string ins = "insert into User_Reg_tab values("+regid+",'"+txtName.Text+"','"+txtEmail.Text+"','"+txtPhone.Text+"','"+txtAddress.Text+"',"+txtPincode.Text+","+txtAge.Text+",'"+path+"','active')";
            int i = ob.Fn_NonQuery(ins);
            if(i==1)
            {
                string inslog = "insert into Login_tab values("+regid+",'"+txtUsername.Text+"','"+txtPassword.Text+"','user')";
                int j = ob.Fn_NonQuery(inslog);
                if (i == 1 && j==1)
                {
                    Label9.Visible = true;
                    Label9.Text = "Successfully registered";
                }
            }
        }
    }

}