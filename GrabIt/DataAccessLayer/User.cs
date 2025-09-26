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
    public class User
    {
        static SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["connect"].ConnectionString);
        static SqlCommand cmd = new SqlCommand();
        static DataTable dt = new DataTable();

        public static DataTable AdminLogin(string username, string pwd)
        {
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "select * from tbluser where username='" + username + "' and pwd='" + pwd + "'";
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            return dt;
        }
        public static UserModel UserLogin(string email, string pwd)
        {
            conn.Open();
            cmd.Connection = conn;
            cmd.CommandText = "select * from tbluser where emailaddress='" + email + "' and pwd='" + pwd + "' ";
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            conn.Close();
            UserModel u = new UserModel();
            if (dt.Rows.Count > 0)
            {
                u.Log_ID = Convert.ToInt32(dt.Rows[0]["log_ID"]);
                u.Log_Email = dt.Rows[0]["log_email"].ToString();
                u.FirstName = dt.Rows[0]["FirstName"].ToString();
                u.LastName = dt.Rows[0]["LastName"].ToString();
                u.Log_Pass = dt.Rows[0]["log_pass"].ToString();
                u.Gender = dt.Rows[0]["Gender"].ToString();
                u.DOB = dt.Rows[0]["DOB"].ToString();
                u.Mob = dt.Rows[0]["Mob"].ToString();
                u.Phone = dt.Rows[0]["Phone"].ToString();
                u.Role_ID = Convert.ToInt32(dt.Rows[0]["role_ID"]);
                u.City_ID = Convert.ToInt32(dt.Rows[0]["city_ID"]);
            }
            return u;
        }
        public static void Signup( string fisrtname, string lastname,string gender, string dob, string mob,  string phone, string email, string pass, int role_id, int city_id)
        {
            conn.Open();
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = conn;
            cmd.CommandText = "[SP_Add_User]";
            //cmd.Parameters.AddWithValue("@Password", password);
            //cmd.Parameters.AddWithValue("@FirstName", fisrtname);
            //cmd.Parameters.AddWithValue("@LastName", lastname);
            //cmd.Parameters.AddWithValue("@Email", email);
            //cmd.Parameters.AddWithValue("@Contact", contact);
            //cmd.Parameters.AddWithValue("@Address", address);
            cmd.ExecuteNonQuery();
            conn.Close();

        }

        public static int CheckUser(string Email)
        {

            conn.Open();
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = conn;
            cmd.CommandText = "[SP_CheckUser]";
            cmd.Parameters.AddWithValue("@Email", Email);
            int count = Convert.ToInt32(cmd.ExecuteScalar());
            return count;
        }

        public static void ChangePassword(string Email, string Password)
        {
            conn.Open();
            cmd.CommandType = System.Data.CommandType.StoredProcedure;
            cmd.Connection = conn;
            cmd.CommandText = "[SP_ChangePassword]";
            cmd.Parameters.AddWithValue("@Password", Password);
            cmd.Parameters.AddWithValue("@Email", Email);
            cmd.ExecuteNonQuery();
            conn.Close();
        }
    }
}