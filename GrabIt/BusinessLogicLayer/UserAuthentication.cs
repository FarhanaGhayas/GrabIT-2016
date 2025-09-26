using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class UserAuthentication
    {
        public static void Authentication()
        {
            //Encapsulates all HTTP-specific information about an individual HTTP request.
            if (HttpContext.Current.Session["UserID"] == null)
            {
               HttpContext.Current.Response.Redirect("login.aspx");
            }

            
        }
    }
}