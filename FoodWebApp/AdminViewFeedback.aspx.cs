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
    public partial class ViewUserFeedback : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                
                Fn_Grid();   
            }
        }

        public void Fn_Grid()
        {
            string str = "SELECT dbo.Feedback_tab.Feedback_Id, dbo.Feedback_tab.Product_Id, " +
                "dbo.Feedback_tab.Feedback_Messages, dbo.Feedback_tab.Feedback_Status," +
                " dbo.Product_tab.Product_Name, dbo.User_Reg_tab.Name, dbo.User_Reg_tab.User_Phone, " +
                "dbo.User_Reg_tab.User_Email FROM dbo.User_Reg_tab " +
                "INNER JOIN dbo.Feedback_tab ON dbo.User_Reg_tab.User_Id = dbo.Feedback_tab.User_Id" +
                " INNER JOIN dbo.Product_tab ON dbo.Feedback_tab.Product_Id = dbo.Product_tab.Product_Id where" +
                " Feedback_tab.Feedback_Status='active'";
            DataSet ds = ob.Fn_Adapter_Dataset(str);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Command(object sender, CommandEventArgs e)
        {
            int fid=Convert.ToInt32(e.CommandArgument);
            Session["fid"] = fid;
            Response.Redirect("ReplyToUser.aspx");
        }

        
    }
}