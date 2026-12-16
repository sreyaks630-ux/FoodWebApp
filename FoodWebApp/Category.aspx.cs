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
    public partial class Category : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btninsert_Click(object sender, EventArgs e)
        {
            string path = "~/CategoryPhoto/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(path));

            string s = "insert into Category_tab values('"+txtName.Text+"','"+path+"','"+txtDescription.Text+"','available')";
            int i = ob.Fn_NonQuery(s);
            if(i==1)
            {
                Label4.Visible = true;
                Label4.Text = "inserted";
            }
        }
    }
}