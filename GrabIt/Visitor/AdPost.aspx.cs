using GrabIt.BusinessLogicLayer;
using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GrabIt.Visitor
{
    public partial class AdPost : System.Web.UI.Page
    {
        int UserID
        {
            get {
                return Convert.ToInt32(Session["UserID"]); 
            }
        }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!Page.IsPostBack)
	        {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("login.aspx");
                }
                else
                {
                   // UserID = Convert.ToInt32(Session["UserID"]);
                    ddl_Categ.DataSource = FetchData.FetchCategory();
                    ddl_Categ.DataTextField = "cat_Name";
                    ddl_Categ.DataValueField = "cat_ID";
                    ddl_Categ.DataBind();

                    //rpr_adPrice.DataSource = FetchData.FetchPricingList();
                    //rpr_adPrice.DataBind();
                    FillData();
                    
                }


	        }   
            
        }

        private void FillData()
        {
          IEnumerable<tblPricing> price =  FetchData.FetchPricingList();
          foreach (tblPricing p in price)
          { 
            rdPrice.Items.Add(new ListItem( " "+ p.pr_days +" Days ----------- $ " +p.pr_price.ToString() , p.pr_ID.ToString()));
          }
        }

        protected void lnk_adpost_Click(object sender, EventArgs e)
        {
            if (fu_1.HasFile && fu_2.HasFile && fu_3.HasFile)
            {
                try
                {
                    string proName = txt_title.Text;
                    string desc = txt_desc.Text;
                    string price = txt_price.Text;
                    string quan = txtQuan.Text;
                    string cond = dl_cond.SelectedValue;
                    int catid = Convert.ToInt32(ddl_Categ.SelectedValue);

                    // fetch radio button
                    int prID = Convert.ToInt32(rdPrice.SelectedValue);
                    string ext= Path.GetExtension(fu_1.FileName);
                    string name= Preprocessing.RemoveSpecialCharacters(proName);
                    string filename1 = Server.MapPath("~/images/category/") + name + 1 + ext; 
                   
                    ext = Path.GetExtension(fu_2.FileName);
                    string filename2 = Server.MapPath("~/images/category/") + name + 2 + ext; 
                    
                    ext = Path.GetExtension(fu_3.FileName);
                    string filename3 = Server.MapPath("~/images/category/") + name + 3 + ext; 
                   

                    string im1 = "~/images/category/" + Path.GetFileName(filename1);
                    string im2 = "~/images/category/" + Path.GetFileName(filename2);
                    string im3 = "~/images/category/" + Path.GetFileName(filename3);


                    if (FetchData.PostAd(proName, desc, price, quan, cond, catid, UserID, prID, im1, im2, im3))
                    {
                        fu_1.SaveAs(filename1);
                        fu_2.SaveAs(filename2);
                        fu_3.SaveAs(filename3);
                        Response.Redirect("~/Visitor/postingsuccess.aspx");
                    }
                }

                catch (Exception ex)
                {
                    ClientScript.RegisterClientScriptBlock(this.GetType(), "MyScript", "<script>alert('<br/> Error <br/> Unable to save file <br/> {0}'" + ex.Message+ "')</script>");
                    
                }
            }
        }
    }
}