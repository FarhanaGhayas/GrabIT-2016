using GrabIt.BusinessLogicLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class CompanyRegistration : System.Web.UI.Page
    {
        static string gfname, glname, gemaile, gpass, gphone, ggender;
        static int gcity;
  
        
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_register_Click(object sender, EventArgs e)
        {
            // gfname = ViewState["name"].ToString();
            FetchData.RegisterSeller(gfname, glname, gemaile, gpass, gcity, gphone, ggender, txtCmpName.Text, txtCeo.Text, txtAddress.Text, txtDesig.Text, txtHR.Text, txtNIC.Text, Convert.ToInt32(txtnoOfOfc.Text), txtOpYear.Text, txtph.Text, txtWeb.Text);
            Response.Redirect("login.aspx");
        }

        internal static void PersonalInfo(string fname, string lname, string emaile, string pass, int city, string phone, string gender)
        {
            gfname = fname;
            glname = lname;
            gemaile = emaile;
            gpass = pass;
            gphone = phone;
            ggender = gender;
            gcity = city;
        }
    }
}