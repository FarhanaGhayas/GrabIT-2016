using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class Ads : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!Page.IsPostBack)
            {
                //if (Session["UserID"] == null)
                //{
                //    Response.Redirect("login.aspx");
                //}
                //else
                //{
                //userID = Convert.ToInt32(Session["UserID"]);
                rpr_myads.DataSource = FetchData.FetchAdDetails("Approve");
                rpr_myads.DataBind();
                //}
                  if (!string.IsNullOrEmpty(Request.QueryString["duration"]))
                  {
                      if (Request.QueryString["duration"] == "cmplt")
	                  {
		                    
	                  }
                      else if (Request.QueryString["duration"] == "abtToCmplt")
	                  {
		                            
	                  }
                      
                  }
                
            }
        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }
           
         public static string GetRemainingDays(string date)
        {
             DateTime EndDate=System.DateTime.Now.Date;
             DateTime StartDate = DateTime.ParseExact(date, "dd-MM-yyyy", System.Globalization.CultureInfo.InvariantCulture);
            return ((EndDate - StartDate).TotalDays).ToString();
        }
      
        protected void lnk_action_Click(object sender, EventArgs e)
        { 
            LinkButton btnid=null;
            Literal email = null, firstname = null;
            LinkButton btn = (LinkButton)sender;
            int adid = Convert.ToInt32(btn.CommandArgument);


            if (btn.CommandName == "Cancel")
            {
                Literal days = null;
                foreach (RepeaterItem item in rpr_myads.Items)
                {
                    btnid = (LinkButton)item.FindControl("lnk_adName");
                    if (Convert.ToInt32(btnid.CommandArgument) == adid)
                    {
                        email = (Literal)item.FindControl("lt_email");
                        firstname = (Literal)item.FindControl("lt_customer");
                        days = (Literal)item.FindControl("lt_days");
                        break;
                    }

                }
                if (Convert.ToInt32(days.Text) <= 0)
                {
                    FetchData.UpdateAd(adid, "Cancel");
                    string body = MailSending.SetMailParameters(firstname.Text, "Your ad has been cancelled due to package completion  Kindly renew your package (ad request). Thank you for Using our services");
                    MailSending.SendMail(email.Text, "Ad Request Cancel", body);


                }

                else
                {
                    // message 
                }

            }

            else
                Response.Redirect("~/Visitor/AdDetails.aspx?id=" + adid);

            rpr_myads.DataSource = FetchData.FetchAdDetails("Approve");
            rpr_myads.DataBind();

        }
    }
}