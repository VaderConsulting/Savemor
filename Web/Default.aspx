<%@ Page Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Web.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Home</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="body" runat="server">
    <div id="body">
        <section class="content-wrapper main-content clear-fix">
            <table class="home">
                <tr>
                    <%  
                        IEnumerable<Database.Category> Categories = Web.Helper.GetCategories();

                        int i = 0;
                        foreach (Database.Category c in Categories)
                        {
                            i++;

                            Response.Write("\n");
                            Response.Write("                        <td class='autowidth'>&nbsp;</td>" + "\n");
                            Response.Write("                        <td class='home'>" + "\n");
                            Response.Write("                            <img src='Images/savebubble.png' class='savebubble' />" + "\n");
                            Response.Write("                            <a class='category' href='Products.aspx?CategoryID=" + c.ID + "&Skip=20&Page=1&View=All'>" + "\n");
                            Response.Write("                                <img class='category' src='" + c.Image + "' alt='" + c.Name + "' title='" + c.Name + " image' />" + "\n");
                            Response.Write("                            </a>" + "\n");
                            Response.Write("                            <br />" + "\n");
                            Response.Write("                            <img src='Images/ticksmall.png' class='categorytick' />" + "\n");
                            Response.Write("                            <span class='saving'>" + c.Saving + "%</span>" + "\n");
                            Response.Write("                            <span class='categoryname'>" + c.Name + "</span>\n");
                            Response.Write("                        </td>" + "\n");
                            if (i % 4 == 0)
                            {
                                Response.Write("                    </tr>" + "\n");
                                Response.Write("                    <tr>" + "\n");
                            }
                        }
                        
                    %>
                </tr>
            </table>
        </section>
    </div>
</asp:Content>
