using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class SignUp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!Page.IsPostBack)
            {
                Modal_Login.Show();
                ddl_country.DataSource = FetchData.FetchCountry();
                ddl_country.DataTextField = "city_name";
                ddl_country.DataValueField = "city_ID";
                ddl_country.DataBind();

                LoadCity();
            }
        }


        public void LoadCity() {
            ddl_city.DataSource = FetchData.FetchCity(ddl_country.SelectedValue.ToString());
            ddl_city.DataTextField = "city_name";
            ddl_city.DataValueField = "city_ID";
            ddl_city.DataBind();
        }

        

        protected void btn_register_Click(object sender, EventArgs e)
        {
           
            string gender;
            if (rb_female.Checked)
            {
                gender = "Female";
            }
            else
                gender = "Male";
            ViewState["name"] = txt_firstname.Text;
            CompanyRegistration.PersonalInfo(txt_firstname.Text, txt_lastName.Text, txt_email.Text, txt_pass.Text, Convert.ToInt32(ddl_country.SelectedValue), txt_phone.Text, gender);
            Response.Redirect("CompanyRegistration.aspx");
           
        }

        protected void btnLoginTwitter_Click(object sender, EventArgs e)
        {
        
            // oauth application keys
            var oauth_token = "2316681709-rktIyTgsQ5BmBUdbPMT1CjHL82sdmkYDvGUKKre";
            var oauth_token_secret = "cPkUFXTVzAJoberh4Ipm42sBuYRU0USA2qmgzj0cblnIe";
            var oauth_consumer_key = "9CpFOYlg2SOudEZkoczC2bUgI";
            var oauth_consumer_secret = "izbCE8CsjWVZJrxFHSotU2HhzeJSYlKrAeL6e01FUtGtvOhKzR";
            
            OAuthHelper oauthhelper = new OAuthHelper();
            string requestToken = oauthhelper.GetRequestToken();

            if (string.IsNullOrEmpty(oauthhelper.oauth_error))
                Response.Redirect(oauthhelper.GetAuthorizeUrl(requestToken));
            else
                Response.Write(oauthhelper.oauth_error);

        }

        protected void ddl_country_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadCity();
        }

       
    }

}