using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GrabIt.BusinessLogicLayer;

namespace GrabIt.Admin
{
    public partial class CustomerIssues : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                rpr_complains.DataSource = FetchData.FetchComplains();
                rpr_complains.DataBind();
            }
        }
    }
}