using GrabIt.ModelLayer;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class UserSession
    {
        public static string UserName
        {
            get
            {
                if (HttpContext.Current.Session["UserName"] != null)
                {
                    return HttpContext.Current.Session["UserName"].ToString();
                }
                return null;
            }
            set
            {
                HttpContext.Current.Session["UserName"] = value;
            }
        }
        public static UserModel User
        {
            get
            {
                if (HttpContext.Current.Session["User"] == null)
                {
                    HttpContext.Current.Session["User"] = new UserModel();
                }
                return (UserModel)HttpContext.Current.Session["User"];
            }
            set
            {
                HttpContext.Current.Session["User"] = value;
            }
        }
    }
    
}