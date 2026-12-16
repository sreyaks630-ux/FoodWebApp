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
    public partial class ViewAllProduct : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Fn_Bind();
            }
        }
        public void Fn_Bind()
        {
            //string s = "select * from Product_tab where Product_Status='available' and Category_Id="+Session["Category_Id"]+"";
            string s = "select * from Product_tab where Product_Status='available' and Category_Id=" + Session["Category_Id"] + "";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["Product_Id"] = getid;
            Response.Redirect("ViewOneProduct.aspx");
        }
    }
}