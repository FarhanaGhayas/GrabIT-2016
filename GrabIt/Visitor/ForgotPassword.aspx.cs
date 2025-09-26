using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_send_Click(object sender, EventArgs e)
        {

            if (MailSending.SendMail(txt_email.Text, "Password Recovery", "Your Password is " + FetchData.FetchPassword(txt_email.Text)))
            {
                //alert
                Page.ClientScript.RegisterStartupScript(this.GetType(), "scriptkey", "<script>alert('Password has been changed successfully');</script>");
                Session.RemoveAll();
                Response.Redirect("~/Visitor/login.aspx");
            }
            else
            {
                //alert error
                Page.ClientScript.RegisterStartupScript(this.GetType(), "scriptkey", "<script>alert('Sorry!!! you have entered wrong password');</script>");
            }
        }
    }
}