
using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class CategoryDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!Page.IsPostBack)
            {
                // side bar
                rpr_categ.DataSource = FetchData.FetchCategory();
                rpr_categ.DataBind();

                rpr_country.DataSource = FetchData.FetchCountry();
                rpr_country.DataBind();
                
                // after twitter login
                if (Request.QueryString["oauth_token"] != null && Request.QueryString["oauth_verifier"] != null)
                {
                    if (AccessTwitter.TwtLogin(Request.QueryString["oauth_token"], Request.QueryString["oauth_verifier"]))
                    {
                        rpr_ads.DataSource = FetchData.FetchFvtAds(Session["TwtUserID"].ToString());
                        rpr_ads.DataBind();
                    }
                }


                else
                {
                    //************* Main repeater

                    // if category selected
                    if (!string.IsNullOrEmpty(Request.QueryString["catid"]))
                    {
                        int id = Convert.ToInt32(Request.QueryString["catid"]);
                        rpr_ads.DataSource = FetchData.FetchAds(id, "Approve");
                        rpr_ads.DataBind();
                    }

                    else if (!string.IsNullOrEmpty(Request.QueryString["srch"]))
                    {
                        rpr_ads.DataSource = FetchData.FetchAdsBySearch(Request.QueryString["srch"]);
                        rpr_ads.DataBind();
                    }

                    else
                    {
                        // if nothing selected
                        rpr_ads.DataSource = FetchData.FetchAds("Approve");
                        rpr_ads.DataBind();
                    }
                }

               
              
            }


        }

        public static string GetFirstImage(int AdId)
        {
            return FetchData.FetchAdImages(AdId).First().img_Name;
        }

        protected void btn_productByPrice_Click(object sender, EventArgs e)
        {

        }

        protected void lnk_byCat_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            Response.Redirect("~/Visitor/CategoryDetails.aspx?id="+ btn.CommandArgument);
        }

        protected void lnk_byCountry_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            Response.Redirect("~/Visitor/CategoryDetails.aspx?cid=" + btn.CommandArgument);
        }
        }
    }
