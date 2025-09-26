using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack && Session["UserID"] != null)
            {
              //  Response.Redirect("login.aspx");
            }
        }

       

        protected void btnLogin_Click(object sender, EventArgs e)
        {

            string uname = txtname.Text;
            string p = txtpass.Text;
            if (IsValid)
            {
                tblUser User = (tblUser)FetchData.ValidateUser(uname, p);
                if (  User != null)
                {
                    
                    FormsAuthentication.RedirectFromLoginPage(uname, chk_remember.Checked);
                    //Session.SessionID = txtUserName.Value;
                    Session.Add("UserName", User.FirstName);
                    Session.Add("UserID", User.log_ID);

                    
                    if (chk_remember.Checked)
                    {
                        HttpCookie cookie = Response.Cookies[FormsAuthentication.FormsCookieName];
                        cookie.Expires = DateTime.Now + new TimeSpan(7, 0, 0, 0);//it will save the user name & the pass for 7 days.

                    }
                  

                    Response.Redirect("UserPanel.aspx");
                }
             
                else
                {
                  
                    Modal_Login.Show();
                }
            }

          
        }

        protected void btnloginwithTwitter_Click(object sender, EventArgs e)
        {

            /***** 
             * This application will be able to:
                    Read Tweets from your timeline.
                    See who you follow, and follow new people.
                    Update your profile.
                    Post Tweets for you.
             *****/
            // oauth application keys
            //var oauth_token = "2316681709-rktIyTgsQ5BmBUdbPMT1CjHL82sdmkYDvGUKKre";
            //var oauth_token_secret = "cPkUFXTVzAJoberh4Ipm42sBuYRU0USA2qmgzj0cblnIe";
            //var oauth_consumer_key = "9CpFOYlg2SOudEZkoczC2bUgI";
            //var oauth_consumer_secret = "izbCE8CsjWVZJrxFHSotU2HhzeJSYlKrAeL6e01FUtGtvOhKzR";
            //credent = new TwitterCredentials(oauth_consumer_key, oauth_consumer_secret);

           
            //// Go to the URL so that Twitter authenticates the user and gives him a PIN code
            //var url = CredentialsCreator.GetAuthorizationURL(credent);

            //// This line is an example, on how to make the user go on the URL
            //Process.Start(url);

            OAuthHelper oauthhelper = new OAuthHelper();
            string requestToken = oauthhelper.GetRequestToken();

            if (string.IsNullOrEmpty(oauthhelper.oauth_error))
                Response.Redirect(oauthhelper.GetAuthorizeUrl(requestToken));
            else
                //  Response.Write(oauthhelper.oauth_error);
            Page.ClientScript.RegisterStartupScript(this.GetType(), "scriptkey", "<script>alert('Unable to connect to the remote server');</script>");
            // alert(Unable to connect to the remote server);

            
        }
    }
}