using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class CompanyDetails : System.Web.UI.Page
    {
        int compID;
        protected void Page_Load(object sender, EventArgs e)
        {
            compID = Convert.ToInt32(Request.QueryString["cmp_ID"]);
            LoadUserDetails();
            lstUser.DataSource = FetchData.FetchUserByCmpID(compID);
            lstUser.DataBind();

        }

        private void LoadUserDetails()
        {

            lt_cmpny.DataSource = FetchData.FetchComapny(compID);
            lt_cmpny.DataBind();

            //dl_cmpny.DataSource = FetchData.FetchComapny(logID);
            //dl_cmpny.DataBind();


        }
        protected void lstUser_ItemCommand(object sender, ListViewCommandEventArgs e)
        {
            Label lb = (Label)e.Item.FindControl("lbl_ID");
            int id = Convert.ToInt32(lb.Text);

            switch (e.CommandName)
            {
                case "View":
                    Response.Redirect("UserDetails.aspx?log_ID=" + id);
                    break;
                case "Del":
                    FetchData.DeleteUser(id);

                    break;
            }
        }

       
    }
}