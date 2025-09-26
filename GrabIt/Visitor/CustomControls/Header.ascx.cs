using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor.Custom_Controls
{
    public partial class Header : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                if (Session["TwtUserID"] == null)
                {
                    
                }
                else
                {
                        lnk_Login.Text = Session["UserName"].ToString();
                        lnk_Signup.Text = "Logout";
                }
              
            }

        }

        protected void lnk_Login_Click(object sender, EventArgs e)
        {
            if (lnk_Login.Text == "Login")
            {
                Response.Redirect("login.aspx");
            }
            else
            {

            }
        }

        protected void lnk_Signup_Click(object sender, EventArgs e)
        {
            if (lnk_Signup.Text == "Signup")
            {
                Response.Redirect("Signup.aspx");
            }
            else
            {
                Session.RemoveAll();
                Response.Redirect("login.aspx");
                lnk_Signup.Text = "SignUp";
                lnk_Login.Text = "Login";
            }
        }
    }
}