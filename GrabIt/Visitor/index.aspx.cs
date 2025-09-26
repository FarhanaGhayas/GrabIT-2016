using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
              
                var cat = FetchData.FetchCategory();

                if (cat != null)
                {
                    rpr_cat.DataSource = cat;
                    rpr_cat.DataBind();
                }

                if (Session["TwtUserID"] == null)
                {
                    rpr_fvt.Visible = false;
                    dv_fvt.Visible = true;
                    
                }
                else 
                {
                    rpr_fvt.DataSource = FetchData.FetchFvtAds(Session["TwtUserID"].ToString());
                    rpr_fvt.DataBind();
                    rpr_fvt.Visible = true;
                    dv_fvt.Visible = false;
                }
            }
           
        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }


        protected void lnk_catDetails_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)(sender);
            Response.Redirect("~/Visitor/CategoryDetails.aspx?catid=" + btn.CommandArgument);
        }

        protected void lnk_login_Click(object sender, EventArgs e)
        {
            OAuthHelper oauthhelper = new OAuthHelper();
            string requestToken = oauthhelper.GetRequestToken();

            if (string.IsNullOrEmpty(oauthhelper.oauth_error))
                Response.Redirect(oauthhelper.GetAuthorizeUrl(requestToken));
            else
                //  Response.Write(oauthhelper.oauth_error);
                Page.ClientScript.RegisterStartupScript(this.GetType(), "scriptkey", "<script>alert('Unable to connect to the remote server');</script>");
         
        }

        protected void lnk_find_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Visitor/CategoryDetails.aspx?srch="+txt_srch.Text);
        }
    }
}