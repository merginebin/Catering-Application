<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Food.aspx.cs" Inherits="CateringApp.Food" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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


.service-card:hover { transform:translateY(-10px) scale(1.03); box-shadow:0 20px 45px rgba(0,0,0,0.15); }


.service-img { width:100%; height:300px; border-radius:15px; object-fit:cover; transition:0.5s; }
.service-card:hover .service-img { transform:scale(1.12); }


.service-title { font-size:22px; font-weight:700; margin-top:10px; color:#333; }
</style>


<div class="service-wrapper">


<%-- SERVICE BOX 1 (Static Image + Static Redirect, Name From DB Row 1) --%>
<asp:LinkButton runat="server" ID="BtnVeg" OnClick="BtnVeg_Click" BorderStyle="None" Font-Underline="false">
<asp:Panel runat="server" CssClass="service-card" onclick="BtnVeg_Click">
 <img src="Images/Food/Veg.jpg" class="service-img" />
<div class="service-title"><asp:Label ID="lblService1" runat="server" /></div>
       
</asp:Panel>
 </asp:LinkButton>


<%-- SERVICE BOX 2 (Static Image + Static Redirect, Name From DB Row 2) --%>
<asp:Panel runat="server" CssClass="service-card" onclick="BtnNonVeg_Click">
 <asp:LinkButton runat="server" ID="BtnNonVeg" OnClick="BtnNonVeg_Click" Font-Underline="false">
<img src="Images/Food/Nonveg.jpg" class="service-img" />
<div class="service-title"><asp:Label ID="lblService2" runat="server" /></div>
</asp:LinkButton>
</asp:Panel>
</div>

</asp:Content>
