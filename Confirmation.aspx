<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Confirmation.aspx.cs" Inherits="CateringApp.Confirmation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
     .btn {
     width:150px;
     margin-top: 20px;
     padding: 12px;
     background: #ff5722;
     border: none;
     color: white;
     border-radius: 10px;
     cursor: pointer;
     font-size: 18px;
 }
 .btn:hover {
     background: #e64a19;
 }
 #link{
     text-underline-offset;
 }

    </style>
    <div style="text-align:center; padding:40px;">
    <h1 style="color:green; font-size:40px;">🎉 Booking Successful! 🎉</h1>
    <p style="font-size:20px;">Thank you for booking with us!</p>
    <p style="font-size:18px;">We will contact you shortly.</p>

    <h3>📞 Contact: +91 9876543210</h3>
    <h3>📧 Email: support@catering.com</h3>

    <br/>
         <asp:Button ID="BtnHome" Text="Go Booking" CssClass="btn" runat="server" OnClick="BtnHome_Click"  />
</div>
</asp:Content>
