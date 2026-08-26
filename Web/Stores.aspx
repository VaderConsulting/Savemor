<%@ Page Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Stores.aspx.cs" Inherits="Web.Stores" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Stores</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="body" runat="server">
    <div id="body">
    <%
        IEnumerable<Database.Store> Stores = Web.Helper.GetStores();     
    %>
    <div class="textwithmargins">
        <h2>Stores</h2>
        <h4>
            <%
            foreach (Database.Store store in Stores)
            {
                Response.Write(store.Town);
                Response.Write("&nbsp;");
            }
            %>
            </h4>
        <br />
    </div>
    <table class="storedetails">
        <%
            foreach (Database.Store store in Stores)
        {%>
        <tr class="store">
            <td class="storegreenbox">
                <div class="storegreenboxtitle">
                    <% = store.Name %><br />
                    ~ <% = store.Town %> ~
                </div>
                <div class="storegreenboxinfo">
                    <% = store.Address %><br />
                    <% = store.Town %> <% = store.State %> <% = store.Postcode %><br />
                    Ph <% = store.Phone %>
                </div>
            </td>
            <td class="storeopeningtimes">
                <ul class="storeopeningtimeslist">
                    <li>Monday</li>
                    <li>Tuesday</li>
                    <li>Wednesday</li>
                    <li>Thursday</li>
                    <li>Friday</li>
                    <li>Saturday</li>
                    <li>Sunday / Public Holidays</li>
                </ul>
            </td>
            <td class="storeopeningtimes">
                <ul class="storeopeningtimeslist">
                    <li><% = store.OpenMonday %> - <% = store.CloseMonday %></li>
                    <li><% = store.OpenTuesday %> - <% = store.CloseTuesday %></li>
                    <li><% = store.OpenWednesday %> - <% = store.CloseWednesday %></li>
                    <li><% = store.OpenThursday %> - <% = store.CloseThursday %></li>
                    <li><% = store.OpenFriday %> - <% = store.CloseFriday %></li>
                    <li><% = store.OpenSaturday %> - <% = store.CloseSaturday %></li>
                    <li>
                    <%
                        if (store.OpenSunday != store.CloseSunday)
                        {
                            Response.Write(store.OpenSunday + " - " + store.CloseSunday);
                        }
                        else    
                        {
                            Response.Write(store.OpenSunday);
                        }
                    %>
                    </li>
                </ul>
            </td>
            <td rowspan="2">
                <img src="<% = store.MapURL %>" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <% } %>
    </table>
</div>
</asp:Content>
