using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack && Session["admin"] != null)
            {
                Response.Redirect("DashBoard.aspx");
            }
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string uname = txtUsername.Text;
            string p = txtPassword.Text;
            if (uname == "admin" && p == "admin")
            {

                FormsAuthentication.RedirectFromLoginPage(uname, chk_remember.Checked);
                //Session.SessionID = txtUserName.Value;
                Session["admin"] = "admin";


                if (chk_remember.Checked)
                {
                    HttpCookie cookie = Response.Cookies[FormsAuthentication.FormsCookieName];
                    cookie.Expires = DateTime.Now + new TimeSpan(7, 0, 0, 0);//it will save the user name & the pass for 7 days.

                }


                Response.Redirect("DashBoard.aspx");
            }
            else
            {
                Page.ClientScript.RegisterStartupScript(this.GetType(), "scriptkey", "<script>alert('User name or Password is incorrect');</script>");
            }
        }
    }
}