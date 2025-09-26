using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
namespace GrabIt.Visitor
{
    public partial class UserPanel : System.Web.UI.Page
    {  
      static tblUser user;
        public int UserID
        {
            get
            {   return Convert.ToInt32(Session["UserID"]);
                
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
          
            
            if (!Page.IsPostBack)
            {
                if ( Session["UserID"] == null)
                {
                    Response.Redirect("~/Visitor/login.aspx");
                }

                lt_pendingcount.Text = FetchData.CountAdRows(UserID, "Pending").ToString();
                lt_adcount.Text = FetchData.CountAdRows(UserID, "Approve").ToString();
                lt_queriescount.Text = FetchData.CountQueryRows(UserID, "Query").ToString();
                user = FetchData.FetchSingleUser(Convert.ToInt32(Session["UserID"]));
                lt_username.Text = user.FirstName;
                lt_user2.Text = user.FirstName + " " + user.LastName;
                txt_firstname.Text = user.FirstName;
                txt_lastname.Text = user.LastName;
                txt_Phone.Text = user.Phone;
                   
                txt_email.Text = user.log_email;
                if (user.Gender == "Male")
                {
                    rb_male.Checked = true;
                }
                else
                    rb_female.Checked = true;
                ddl_country.DataSource = FetchData.FetchCountry();
                ddl_country.DataTextField = "city_name";
                ddl_country.DataValueField = "city_ID";
                ddl_country.DataBind();

                LoadCity();
                ddl_city.SelectedValue = user.cityID.ToString();
                tblCity city= FetchData.FetchCountry(Convert.ToInt32(user.cityID));
                ddl_country.SelectedValue = city.cntryName;
                LoadCity();
               
            }
        }


        public void LoadCity()
        {
            ddl_city.DataSource = FetchData.FetchCity(ddl_country.SelectedValue.ToString());
            ddl_city.DataTextField = "city_name";
            ddl_city.DataValueField = "city_ID";
            ddl_city.DataBind();
        }

        

        protected void btn_update_Click(object sender, EventArgs e)
        {
            string gender;
            if (rb_male.Checked)
            {
                gender = "Male";
            }
            else
            {
                gender = "Female";
            }
            FetchData.UpdateUser(UserID,txt_firstname.Text, txt_lastname.Text, txt_Phone.Text, txt_email.Text,gender,Convert.ToInt32(ddl_city.SelectedValue));

        }

        protected void ddl_country_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadCity();
        }

        protected void btn_updatepwd_Click(object sender, EventArgs e)
        {
            if (txt_pwd.Text == user.log_pass)
            {
                FetchData.UpdateUser(UserID, txt_confirmpwd.Text);
                //ClientScript.RegisterClientScriptBlock(typeof(),"alert","Ok");
                
            }
            else
            {
                // alert passwrd doesnt match
            }
        }
    }
}