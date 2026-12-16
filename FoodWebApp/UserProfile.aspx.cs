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
    public partial class UserProfile : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                fn_bind();

            }
            
        }
        public void fn_bind()
        {
            string s = "select * from Category_tab where Category_Status='available'";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

       

        protected void ImageButton1_Command1(object sender, CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["Category_Id"] = getid;
            Response.Redirect("ViewAllProduct.aspx");
        }

       
    }
}