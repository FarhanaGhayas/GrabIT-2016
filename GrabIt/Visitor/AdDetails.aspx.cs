using GrabIt.BusinessLogicLayer;
using GrabIt.DataAccessLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class AdDetails : System.Web.UI.Page
    {
        public int AdID
        {
            get
            {
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    return Convert.ToInt32(Request.QueryString["id"]);
                }
                return 1;
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
             
            if (!Page.IsPostBack)
            {
                fillDetails();
            }
        }

        
        void fillDetails() 
        {
            var ad = FetchData.FetchAdsWithImagesByAd(AdID);

            if (ad != null)
            {
                lt_adName.Text = ad.ad_ProductName;
                lt_categ.Text = ad.cat_Name;
                lt_categ2.Text = ad.cat_Name;
               
                lt_cond.Text = ad.ad_condition;
                lt_desc.Text = ad.ad_desc; 
               
                lt_price.Text = ad.ad_price;
                lt_price2.Text = ad.ad_price;
                Image1.ImageUrl = ad.img_Name;
                //lt_comp.Text = ad.cmp_Name;
                //lt_loc.Text = ad.city_name;
                //lt_loc2.Text = ad.city_name;
                
            }

             var img = FetchData.FetchAdImages(AdID);

            
             if (img != null)
             {
                 Image1.ImageUrl = img.ElementAt(0).img_Name;
                 Image2.ImageUrl = img.ElementAt(1).img_Name;
                 Image3.ImageUrl = img.ElementAt(2).img_Name;
                 Image4.ImageUrl = img.ElementAt(0).img_Name;
                 Image5.ImageUrl = img.ElementAt(1).img_Name;;
                 Image6.ImageUrl = img.ElementAt(2).img_Name;
             }
        }

        protected void btnSendMsg_Click(object sender, EventArgs e)
        {
            if (Session["TwtUserID"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                tblMailBox msg = new tblMailBox();
                msg.userID = Session["TwtUserID"].ToString();
                msg.subject = "Query";
                msg.body = txtmsg.Text;
                msg.recipient = txtmsgname.Text;
                msg.adid = AdID;
                msg.date = string.Format("{0:dd/MM/yyyy}", DateTime.Now);
                msg.time = string.Format("{0:hh:mm:ss tt}", DateTime.Now);
              
                FetchData.SendMessage(msg);
            }
           

        }


        protected void btnreport_Click(object sender, EventArgs e)
        {
            if (Session["TwtUserID"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
          
            
                tblMailBox msg = new tblMailBox();
                msg.userID = Session["TwtUserID"].ToString();
                msg.subject = ddlreportreason.SelectedItem.ToString();
                msg.body = txtreport.Text;
                msg.date = string.Format("{0:dd/MM/yyyy}", DateTime.Now);
                msg.time = string.Format("{0:hh:mm:ss tt}", DateTime.Now);
                msg.recipient = txtreportemail.Text;
                msg.adid = AdID;
                FetchData.SendMessage(msg);
            }
        }

        protected void lnk_savead_Click(object sender, EventArgs e)
        {
            if (Session["TwtUserID"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                FetchData.SaveAd(AdID, Session["TwtUserID"].ToString());
            }
        }

        protected void lnk_Sharead_Click(object sender, EventArgs e)
        {
            if (Session["TwtUserID"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                Modal_Share.Show();
            }
        }
    }
}