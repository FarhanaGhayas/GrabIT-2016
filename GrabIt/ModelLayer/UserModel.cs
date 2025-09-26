using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.ModelLayer
{
     
    public class UserModel
    {
        public int Log_ID { get; set; }
        public string Log_Email { get; set; }
        public string Log_Pass { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Gender { get; set; }
        public string DOB { get; set; }
        public string Mob { get; set; }
        public string Phone { get; set; }
        public int City_ID { get; set; }
        public int Role_ID { get; set; }
    }
}