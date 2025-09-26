using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GrabIt.BusinessLogicLayer;
namespace GrabIt.Visitor.Custom_Controls
{
    public partial class SellerPanel : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                 UserAuthentication.Authentication();
                 int id = Convert.ToInt32(Session["UserID"]);
                 lt_pendingcount.Text= FetchData.CountAdRows(id,"Pending").ToString();
                 lt_adcount.Text = FetchData.CountAdRows(id, "Approve").ToString();
                 lt_cancelledReqCount.Text = FetchData.CountAdRows(id, "Cancel").ToString();
                 lt_queriescount.Text = FetchData.CountQueryRows( id, "Query").ToString();
            }
        }
    }
}