using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Web
{
    public partial class Header : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, ImageClickEventArgs e)
        {
            if (SearchText.Text != "")
            {
                Response.Redirect("Products.aspx?Search=" + Server.UrlEncode(SearchText.Text.Trim()), true);
            }
        }
    }
}