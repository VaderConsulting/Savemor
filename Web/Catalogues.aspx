<%@ Page Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Catalogues.aspx.cs" Inherits="Web.Catalogues" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Catalogues</title>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="body" runat="server">
    <div id="body">
        <div class="catalogueflash">
            <object>
                <param name="movie" value="Media/web.swf" />
                <param name="quality" value="high" />
                <embed src="Media/web.swf" type="application/x-shockwave-flash" width="1024" height="768" />
            </object>
        </div>
    </div>
</asp:Content>
