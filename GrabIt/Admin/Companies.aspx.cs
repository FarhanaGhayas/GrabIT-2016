using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class Companies : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
             lstComp.DataSource = FetchData.FetchComapny();
             lstComp.DataBind();

        }
        protected void lstComp_ItemCommand(object sender, ListViewCommandEventArgs e)
        {
            Label lb = (Label)e.Item.FindControl("lbl_ID");
            int id = Convert.ToInt32(lb.Text);

            switch (e.CommandName)
            {
                case "View":
                    Response.Redirect("CompanyDetails.aspx?cmp_ID=" + id);
                    break;
                case "Del":
                     FetchData.DeleteCompany(id);
                     Response.Redirect("Companies.aspx");
                    break;
            }
        }

      
    }
}