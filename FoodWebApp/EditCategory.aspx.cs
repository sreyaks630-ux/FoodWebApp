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
    public partial class EditCategory : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Fn_GridView();
            }
        }
        public void Fn_GridView()
        {
            string s = "select * from Category_tab ";
            DataSet ds = ob.Fn_Adapter_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtname = (TextBox)GridView1.Rows[i].Cells[1].Controls[0];
            TextBox txtdesc = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            TextBox txtstatus = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];
            FileUpload f = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");
            string path = "";
            if (f.HasFile)
            {
                path = "~/CategoryPhoto/" + f.FileName;
                f.SaveAs(MapPath(path));
            }

            string upd = "update Category_tab set Category_Name='" + txtname.Text + "',Category_Description='" + txtdesc.Text + "',Category_Status='" + txtstatus.Text + "',Category_Image='" + path + "' where Category_Id=" + getid + "";
            int a = ob.Fn_NonQuery(upd);
            GridView1.EditIndex = -1;
            Fn_GridView();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Fn_GridView();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Fn_GridView();
        }
    }
}