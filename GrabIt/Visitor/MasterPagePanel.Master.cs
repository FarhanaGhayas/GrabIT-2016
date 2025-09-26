using GrabIt.Visitor.Custom_Controls;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class MasterPagePanel : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                 int rid=2;
                
                 lt_user.Text = Session["UserName"].ToString();
                if (rid == 2)
                {
                    SellerPanel sp = (SellerPanel)Page.LoadControl("CustomControls/SellerPanel.ascx");
                    
                    PlaceHolder1.Controls.Add(sp);
                }
                //else if (rid == 3)
                //{
                //    BuyerPanel sp = (BuyerPanel)Page.LoadControl("CustomControls/BuyerPanel.ascx");
                //    PlaceHolder1.Controls.Add(sp);
                //}
            }
           
           
           


        }

        protected void lnk_Signout_Click(object sender, EventArgs e)
        {
            Session.RemoveAll();
            Response.Redirect("login.aspx");
        }
    }
}