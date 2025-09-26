using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class postingsuccess : System.Web.UI.Page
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
                  }
              }

        }
    }
}