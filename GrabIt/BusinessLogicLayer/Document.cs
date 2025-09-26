using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace GrabIt.BusinessLogicLayer
{
    class Document
    {
        public Document(string @class, string text)
        {
            Class = @class;
            Text = text;
        }
        public string Class { get; set; }
        public string Text { get; set; }
    }
}
