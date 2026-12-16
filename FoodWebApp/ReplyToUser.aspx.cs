using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;

namespace FoodWebApp
{
    public partial class ReplyToUser : System.Web.UI.Page
    {
        ConnectionCls ob = new ConnectionCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //  string s= "select User_Reg_tab.User_Email,User_Reg_tab.Name from Feedback_tab"

                string str = "SELECT dbo.User_Reg_tab.User_Email, dbo.User_Reg_tab.Name" +
                    " FROM dbo.User_Reg_tab INNER JOIN dbo.Feedback_tab ON " +
                    "dbo.User_Reg_tab.User_Id = dbo.Feedback_tab.User_Id where Feedback_tab.Feedback_Id=" + Session["fid"] + "";
                SqlDataReader dr = ob.Fn_Reader(str);
                while (dr.Read())
                {
                    txtname.Text = dr["Name"].ToString();
                    txtuser.Text = dr["User_Email"].ToString();
                }
            }
        }


        protected void Button1_Click1(object sender, EventArgs e)
        {
            SendEmail2("Sreya Selvaraj", txtadmin.Text, "wykh gmhe ovji jcwv", txtname.Text, 
                txtuser.Text, txtsub.Text, txtrplymsg.Text);

            string s = "update Feedback_tab set Reply_Message='" + txtrplymsg.Text + "', Feedback_Status='inactive' where" +
                " Feedback_Id=" + Session["fid"] + "";
            int a = ob.Fn_NonQuery(s);

            if (a == 1)
            {
                Label9.Visible = true;
                Label9.Text = "Successfully send";
            }
        }


        //

        //protected void Button1_Click(object sender, EventArgs e)
        //{
        //    SendEmail2("Sreya Selvaraj", txtadmin.Text, "wykh gmhe ovji jcwv", txtname.Text, txtuser.Text, txtsub.Text, txtrplymsg.Text);

        //    string s = "update Feedback_tab set Reply_Message='" + txtrplymsg.Text + "', Feedback_Status='inactive' where Feedback_Id=" + Session["fid"] + "";
        //    int a = ob.Fn_NonQuery(s);

        //    if (a == 1)
        //    {
        //        Label9.Visible = true;
        //        Label9.Text = "Successfully send";
        //    }



        //}
        public void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail,
            string subject, string body)

        {
            string to = toEmail; //To address    
            string from = yourGmailUserName; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
            client.EnableSsl = true;
            client.UseDefaultCredentials = true;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }

        }

       
    }
    }


    

