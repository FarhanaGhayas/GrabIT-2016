using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace GrabIt.DataAccessLayer
{
    public class Ads
    {
        static SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["connect"].ConnectionString);
        static SqlCommand cmd = new SqlCommand();
        static DataTable dt = new DataTable();

        public static void AddNewAd(string ProductName, string Desc, string ProductImage, int CatId, int Price, int Quan)
        {

            conn.Open();
            // cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "insert into tblAds values (@ProductName,@Desc,@Image,@Cat_Id,@Price,@Quan)";
            cmd.Connection = conn;

            cmd.Parameters.AddWithValue("@ProductName", ProductName);
            cmd.Parameters.AddWithValue("@Desc", Desc);
            cmd.Parameters.AddWithValue("@Image", ProductImage);
            cmd.Parameters.AddWithValue("@Cat_Id", CatId);
            cmd.Parameters.AddWithValue("@Price", Price);
            cmd.Parameters.AddWithValue("@Quan", Quan);

            cmd.ExecuteNonQuery();
            conn.Close();
        }

        public static DataTable GetAds()
        {
            conn.Open();
            cmd.CommandText = "select * from tblAds";
            cmd.Connection = conn;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            return dt;
        }

        public static DataTable GetAds(int Cat_ID)
        {
            conn.Open();
            cmd.CommandText = "select * from tblAds where Cat_ID ='" + Cat_ID + "'";
            cmd.Connection = conn;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            return dt;
        }
        public static DataTable GetAds(string query)
        {
            conn.Open();
            cmd.CommandText = "select * from tblAds where ad_ProductName like '%" + query + "%'";
            cmd.Connection = conn;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            return dt;
        }
        public static DataTable GetAdsDetails(int AdId)
        {
            conn.Open();

            cmd.CommandText = "select * from vw_showAdDetails where ad_ID ='" + AdId + "'";
            cmd.Connection = conn;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            //AdsModel ad = new AdsModel();
            //ad.Ad_ID = Convert.ToInt32(dt.Rows[0]["ad_ID"]);
            //ad.Ad_ProductName = dt.Rows[0]["ad_ProductName"].ToString();
            //ad.Ad_Desc = dt.Rows[0]["ad_Desc"].ToString();
            //ad.Ad_Img = dt.Rows[0]["ad_img"].ToString();
            //ad.Cat_ID = Convert.ToInt32(dt.Rows[0]["Cat_ID"]);
            //ad.Ad_Price = Convert.ToDecimal(dt.Rows[0]["ad_Price"]);
            //ad.Ad_Quan = Convert.ToInt32(dt.Rows[0]["ad_Quan"]);


            return dt;
        }
    }
}