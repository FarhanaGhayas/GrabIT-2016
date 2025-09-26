using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            lstUser.DataSource = FetchData.FetchUser();
            lstUser.DataBind();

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
                    Response.Redirect("Users.aspx");
                    break;
            }
        }

        //protected void lstUser_ItemDeleting(object sender, ListViewDeleteEventArgs e)
        //{

        //}

        //protected void lstUser_ItemDeleted(object sender, ListViewDeletedEventArgs e)
        //{
        //}
    }
}