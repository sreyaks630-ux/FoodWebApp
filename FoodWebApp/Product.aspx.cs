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
    public partial class Product : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { 
                string s = "select Category_Id, Category_Name from Category_tab where Category_Status='available'";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            DDL1.DataSource = ds;
            DDL1.DataTextField = "Category_Name";
            DDL1.DataValueField = "Category_Id";
            DDL1.DataBind();
        }
        }
        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string path = "~/ProductPhoto/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(path));

            string ins = "insert into Product_tab values("+DDL1.SelectedValue+",'"+txtName.Text+"','"+path+"',"+txtPrice.Text+",'available','"+txtDescription.Text+"',"+txtStock.Text+")";
           int i=  ob.Fn_NonQuery(ins);
            if(i==1)
            {
                Label7.Visible = true;
                Label7.Text = "inserted";
            }
            



        }
    }
}