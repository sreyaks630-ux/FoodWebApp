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
    public partial class ViewRegisteredUsers : System.Web.UI.Page
    { ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                Fn_Grid();
            }
        }

        public void Fn_Grid()
        {
            string s = "select * from User_reg_tab where User_Status='active'";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Command(object sender, CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            string updt = "update User_Reg_tab set User_Status='inactive' where User_Id="+getid+" and User_Status='active'";
            int i = ob.Fn_NonQuery(updt);
            Fn_Grid();

        }
    }
}