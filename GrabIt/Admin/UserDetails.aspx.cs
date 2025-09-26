using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class UserDetails : System.Web.UI.Page
    {
        int logID;
        protected void Page_Load(object sender, EventArgs e)
        {
            logID = Convert.ToInt32(Request.QueryString["log_ID"]);
            LoadUserDetails();
            LoadCompanies();

        }

        private void LoadCompanies()
        {
            lstComp.DataSource = FetchData.FetchComapnyByUserID(logID);
            lstComp.DataBind();
        }

        private void LoadUserDetails()
        {
           
            lst_User.DataSource = FetchData.FetchUser(logID);
            lst_User.DataBind();
            
            //dl_cmpny.DataSource = FetchData.FetchComapnyByUserID(logID);
            //dl_cmpny.DataBind();
           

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