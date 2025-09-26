using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class BuyerQueries : System.Web.UI.Page
    {
        int UserID
        {
            get
            {
                return Convert.ToInt32(Session["UserID"]);
            }
        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("login.aspx");
                }
                else
                {
                   
                    rpr_quries.DataSource =FetchData.FetchQueries(UserID);
                    rpr_quries.DataBind();
                }
            }
        }

        protected void img_ad_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            if (btn.CommandName == "Reply")
            {
                
            }
             else if (btn.CommandName == "Delete")
             {

             }
             else
             {
                 Response.Redirect("~/Visitor/AdDetails.aspx?id=" + btn.CommandArgument);
             }
        }
    }
}