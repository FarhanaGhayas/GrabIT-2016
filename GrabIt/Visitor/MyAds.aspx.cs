using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class MyAds : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int userID;
            if (!Page.IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("login.aspx");
                }
                else
                {
                    userID = Convert.ToInt32(Session["UserID"]);
                    rpr_myads.DataSource = FetchData.FetchAdsByLogID(userID,"Approve");
                    rpr_myads.DataBind();
                }
            }
        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }
       
    
        protected void img_ad_Click(object sender, EventArgs e)
        {
             LinkButton btn = (LinkButton)sender;
             if (btn.CommandName == "Edit")
             {
                 
             }
             else if (btn.CommandName == "Share")
             {
                 Modal_Share.Show();
             }
             else if (btn.CommandName == "Delete")
             {
                 FetchData.DeleteAd(Convert.ToInt32(btn.CommandArgument));
             }
             else
             Response.Redirect("~/Visitor/AdDetails.aspx?id="+btn.CommandArgument);
        }
    }
}