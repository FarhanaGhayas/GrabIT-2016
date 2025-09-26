using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;

namespace GrabIt.BusinessLogicLayer
{
    public class MailSending
    {

        internal static string SetMailParameters(string name, string msg  )
        {
            try
            {
                System.IO.StreamReader myFile = new System.IO.StreamReader(HttpContext.Current.Server.MapPath("~/BusinessLogicLayer/Body.txt"));
                string body = myFile.ReadToEnd();
                myFile.Close();


                body = body.Replace("#Name#", name);
                body = body.Replace("#msg#", msg);
                return body;
            }
            catch (Exception ex)
            {
                //  lblMsg.Text = ex.Message;
                return null;
            }
        }

        internal static bool SendMail(string to,string subject,string message)
        {
            try
            {
                const string fromPassword = "precious";
                System.Net.Mail.SmtpClient smtp = new System.Net.Mail.SmtpClient();

                smtp.Host = "smtp.live.com";
                smtp.Port = 25;
                smtp.EnableSsl = true;
                smtp.DeliveryMethod = System.Net.Mail.SmtpDeliveryMethod.Network;
                smtp.Credentials = new NetworkCredential("precious_capricon@hotmail.com", fromPassword);
                smtp.Timeout = 200000;
                MailMessage mail = new MailMessage();
                mail.To.Add(to);
                mail.From = new MailAddress("precious_capricon@hotmail.com");
                mail.Subject = subject;
                mail.Body = message;
                mail.IsBodyHtml = true;
                smtp.Send(mail);
                return true;
            }
            catch (SmtpException ex)
            {
                return false;
            }
        }

    }
}