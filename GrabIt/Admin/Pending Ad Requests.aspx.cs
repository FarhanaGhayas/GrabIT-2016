using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class Pending_Ad_Requests : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int userID;
            if (!Page.IsPostBack)
            {
                //if (Session["UserID"] == null)
                //{
                //    Response.Redirect("login.aspx");
                //}
                //else
                //{
                    //userID = Convert.ToInt32(Session["UserID"]);
                    rpr_myads.DataSource = FetchData.FetchAdDetails("Pending");
                    rpr_myads.DataBind();
                //}
            }
        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }
       

        protected void lnk_action_Click(object sender, EventArgs e)
        {
            LinkButton btnid = null;
            Literal email=null,firstname=null;
            LinkButton btn = (LinkButton)sender;
             int adid= Convert.ToInt32(btn.CommandArgument);


             foreach (RepeaterItem item in rpr_myads.Items)
             {
                 btnid = (LinkButton)item.FindControl("lnk_adName");
                 if (Convert.ToInt32(btnid.CommandArgument) == adid)
                 {
                     email = (Literal)item.FindControl("lt_email");
                     firstname = (Literal)item.FindControl("lt_customer");
                     break;
                 }
            }

            if (btn.CommandName == "Approve")
            {
                // Change ststus and notify user
                 FetchData.UpdateAd(adid,"Approve");
                 string body= MailSending.SetMailParameters(firstname.Text,"Your ad has been approved and posted on our website thank you for Using our services");
                 MailSending.SendMail(email.Text, "Ad Request Approval", body);
                 
            }
           
            else if (btn.CommandName == "Cancel")
            {
                FetchData.UpdateAd(adid,"Cancel");
                string body= MailSending.SetMailParameters(firstname.Text,"Your ad Request has been Cancelled because our team find it inappropriate, Kindly recheck your request. Thank you for Using our services");
                MailSending.SendMail(email.Text, "Ad Request Cancel", body);
                 
           
            }

            else
                Response.Redirect("~/Visitor/AdDetails.aspx?id=" + adid);

            rpr_myads.DataSource = FetchData.FetchAdDetails("Pending");
            rpr_myads.DataBind();
           
        }
    }
}