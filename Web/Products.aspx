<%@ Page Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Web.Products" Debug="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Products</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="body" runat="server">
    <div id="body">
        <%
            int CategoryID = 0;
            int Skip = 20;
            int Page = 1;
            int PageFirstItem = 0;
            int PageLastItem = 0;
            int TotalRecordCount = 0;
            string SearchText = "";
            string View = "";
            System.Data.DataSet Products = null;

            // Get CategoryID
            if (Request.QueryString.Keys.Count > 0)
            {
                CategoryID = Convert.ToInt32(Request.QueryString.Get("CategoryID"));

                Page = Convert.ToInt32(Request.QueryString.Get("Page"));
                
                if (Page < 1) Page = 1;

                SearchText = Server.UrlDecode(Request.QueryString.Get("Search"));
                View = Server.UrlDecode(Request.QueryString.Get("View"));
            }

            if (CategoryID > 0) Products = Web.Helper.GetProducts(CategoryID, Skip, Page, out TotalRecordCount);
            if (SearchText != "" && SearchText != null) Products = Web.Helper.GetProducts(SearchText, Skip, Page, out TotalRecordCount);

            PageFirstItem = ((Page - 1) * Skip) + 1;
            PageLastItem = ((Page) * Skip);
            if (PageLastItem > TotalRecordCount) PageLastItem = TotalRecordCount;
            if (PageLastItem == 0) PageFirstItem = 0;
                
        %>
        <section class="content-wrapper main-content clear-fix">
            <table class="products">
                <tr class="productspagingbar">
                    <td class="productspagingbar" colspan="4">Showing <%=PageFirstItem%>-<%=PageLastItem %> of <%=TotalRecordCount %> products</td>
                    <td class="productsdropdownbox">
                        <select class="SelectionDropdownBox">
                            <option value="ViewAll" selected="selected">View All</option>
                            <option value="Condition">Condition</option>
                            <option value="BrandName">Brand name</option>
                            <option value="Category">Category</option>
                        </select>
                    </td>
                </tr>
                <tr class="greenbackground">
                    <td colspan="4" class="topborder4columns">&nbsp;</td>
                    <td rowspan="999" class="selectionlist">
                        <div class="selectionlist">
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                        </div>
                    </td>
                </tr>
                <tr>
                    <%  
                        int i = 0;

                        if (Products != null)
                        {
                            foreach (System.Data.DataRow p in Products.Tables[0].Rows)
                            {
                                i++;

                                Response.Write("\n");
                                Response.Write("                        <td class='productimage'>" + "\n");
                                Response.Write("                            <a href='Product.aspx?ProductID=" + p["ID"].ToString() + "'>" + "\n");
                                //Response.Write("                                <img class='productmedium' src='" + p["Image"].ToString().Replace("'", "`") + "' alt='" + p["Name"].ToString().Replace("'", "`") + "' title='" + p["Name"].ToString().Replace("'", "`") + "' />" + "\n");
                                Response.Write("                                <img class='productmedium' src='" + Web.Helper.GetProductImage(Convert.ToInt32(p["ScheduleID"]), Convert.ToInt32(p["InStoreOnly"]), Convert.ToInt32(p["EndUseID"]), p["Image"].ToString()) + "' alt='" + p["Name"].ToString().Replace("'", "`") + "' title='" + p["Name"].ToString().Replace("'", "`") + "' />" + "\n");
                                Response.Write("                            </a>" + "\n");
                                Response.Write("                        </td>" + "\n");
                                if (i % 4 == 0)
                                {
                                    Response.Write("                    </tr>" + "\n");
                                    Response.Write("                    <tr>" + "\n");
                                }
                            }
                        }
                        else
                        {
                            Response.Write("                        <td class='productimage'>" + "\n");
                            Response.Write("                        No products found that match your search.");
                            Response.Write("                        </td>" + "\n");
                        } 
                    %>
                </tr>
            </table>
        </section>
    </div>
</asp:Content>
