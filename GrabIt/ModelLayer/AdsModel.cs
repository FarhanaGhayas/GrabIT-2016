using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GrabIt.ModelLayer
{
    public class AdsModel
    {
        public int Ad_ID { get; set; }

        public string Ad_ProductName { get; set; }

        public string Ad_Desc { get; set; }

        public decimal Ad_Price { get; set; }

        public string Ad_Img { get; set; }

        public int Cat_ID { get; set; }

        public int Ad_Quan { get; set; }
    }
}