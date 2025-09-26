using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace GrabIt.DataAccessLayer
{
    public class City
    {
        static SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["connect"].ConnectionString);
        static SqlCommand cmd = new SqlCommand();
        static DataTable dt = new DataTable();
        public static void AddCategory(string Cat_Name)
        {
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "insert into tblCategory values('" + Cat_Name + "')";
            cmd.ExecuteNonQuery();
            conn.Close();
        }
        public static DataTable GetCategory()
        {
            dt.Clear();
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "select * from tblCategory";
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            conn.Close();
            return dt;
        }
        //public static CategoryModel GetCategory(int Cat_ID)
        //{
        //    dt.Clear();
        //    SqlCommand cmd = new SqlCommand();
        //    conn.Open();
        //    cmd.Connection = conn;
        //    cmd.CommandText = "select * from tblCategory where Cat_ID=" + Cat_ID;
        //    SqlDataAdapter da = new SqlDataAdapter(cmd);
        //    da.Fill(dt);
        //    conn.Close();
        //    CategoryModel cm = new CategoryModel();

        //    cm.Cat_ID = Convert.ToInt32(dt.Rows[0]["Cat_ID"]);
        //    cm.Cat_Name= dt.Rows[0]["Cat_Name"].ToString();

        //    return cm;
        //}
        public static void DeleteCategory(int Cat_ID)
        {
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "delete tblCategory where Cat_ID='" + Cat_ID + "')";
            cmd.Parameters.AddWithValue("@CategoryId", Cat_ID);
            cmd.ExecuteNonQuery();
            conn.Close();
        }
        public static void UpdateCategory(int Cat_ID, string Cat_Name)
        {
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "update tblcategory set Cat_Name = '" + Cat_Name + "' where Cat_ID=" + Cat_ID;
            cmd.ExecuteNonQuery();
            conn.Close();
        }
    }
    }
