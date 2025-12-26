<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DecorationDetails.aspx.cs" Inherits="CateringApp.DecorationDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
.details-container {
width: 60%; margin: auto; text-align:center; margin-top:50px;
padding:20px; background:#fff; border-radius:20px;
box-shadow:0 10px 30px rgba(0,0,0,0.1);
}
.details-img {
width:100%; max-height:400px; object-fit:cover; border-radius:20px;
}
.details-title { font-size:28px; font-weight:700; margin-top:20px; }
.details-cost { font-size:22px; color:green; margin-top:10px; font-weight:600; }
.btn-box { margin-top:30px; display:flex; justify-content:center; gap:20px; }
.btn { padding:12px 25px; border-radius:10px; cursor:pointer; font-size:18px; font-weight:600; text-decoration:none; transition:0.3s; }
.book-btn { background:#ff9800; color:#fff; }
.back-btn { background:#333; color:#fff; }
.btn:hover { opacity:0.85; }
</style>


<div class="details-container">
<asp:Image ID="ImgDecoration" runat="server" CssClass="details-img" />
<div class="details-title"><asp:Label ID="LblName" runat="server"></asp:Label></div>
<div class="details-cost">₹ <asp:Label ID="LblCost" runat="server"></asp:Label></div>


<div class="btn-box">
<a href="Decoration.aspx" class="btn back-btn">Back</a>
<a href="DecorationBookingInfo.aspx?id=<%# Request.QueryString["id"] %>" class="btn book-btn">Book Now</a>
</div>
</div>
</asp:Content>
