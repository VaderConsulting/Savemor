using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace DatabaseModel
{
    public class Product
    {
        public Int32 ID{ get; set;}
        public Int32 UPI { get; set; }
        public string Name { get; set; }
        public string Image { get; set; }
        public string Description { get; set; }
        public bool Recommended { get; set; }
        public Int32 ScheduleID { get; set; }

    }
}
