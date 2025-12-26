<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Service.aspx.cs" Inherits="CateringApp.WebForm1" %>
 <asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <style>
.service-wrapper { display:flex; gap:30px; justify-content:center; margin-top:20px; }


.service-card {
    width:360px;
    height:360px;
    padding:10px;
    border-radius:20px;
    background:#ffffff;
    border:1px solid rgba(0,0,0,0.1);
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    transition:0.4s;
    text-align:center;
    cursor:pointer;
    overflow:hidden;
}
.service-hero{text-align:center;border-radius:20px;margin-bottom:40px;}
.service-hero h1{font-size:25px;margin-bottom:10px;}
.service-hero p{font-size:15px;max-width:700px;margin:auto;}


.service-card:hover { transform:translateY(-10px) scale(1.03); box-shadow:0 20px 45px rgba(0,0,0,0.15); }


.service-img { width:100%; height:300px; border-radius:15px; object-fit:cover; transition:0.5s; }
.service-card:hover .service-img { transform:scale(1.12); }


.service-title { font-size:22px; font-weight:700; margin-top:10px; color:#333; }
.service-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:30px;
}
.history-btn{
    background:linear-gradient(135deg,#ff512f,#dd2476);
    color:#fff;
    padding:10px 20px;
    border-radius:30px;
    text-decoration:none;
    font-weight:600;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}
.history-btn:hover{transform:scale(1.05);}
</style>

<div class="service-hero">
<h1>Our Premium Services</h1>
<p>From delicious food to elegant decorations – we handle every detail to make your event unforgettable.</p>
</div>
<div class="service-header">
    <a href="BookingHistory.aspx" class="history-btn">📜 Booking History</a>
</div>
<div class="service-wrapper">

<%-- SERVICE BOX 1 (Static Image + Static Redirect, Name From DB Row 1) --%>
<asp:Panel runat="server" CssClass="service-card" onclick="location.href='Birthday.aspx'">
<img src="Images/Bithday.jpg" class="service-img" />
<div class="service-title"><asp:Label ID="lblService1" runat="server" /></div>
</asp:Panel>


<%-- SERVICE BOX 2 (Static Image + Static Redirect, Name From DB Row 2) --%>
<asp:Panel runat="server" CssClass="service-card" onclick="location.href='Wedding.aspx'">
<img src="Images/Wedding.jpg" class="service-img" />
<div class="service-title"><asp:Label ID="lblService2" runat="server" /></div>
</asp:Panel>
</div>




  </asp:Content>


