<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BookingHistory.aspx.cs" Inherits="CateringApp.BookingHistory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<style>
/* ===== PAGE BACKGROUND ===== */


/* ===== SEARCH CARD ===== */
.history-card {
    max-width: 480px;
    margin: 60px auto;
    background: #fff;
    padding: 35px;
    border-radius: 22px;
    box-shadow: 0 20px 50px rgba(0,0,0,.25);
    text-align: center;
    animation: fadeIn 0.8s ease;
}

.history-card h2 {
    margin-bottom: 25px;
    color: #333;
    font-weight: 700;
}

.history-card input {
    width: 100%;
    padding: 14px;
    border-radius: 30px;
    border: 1px solid #ccc;
    font-size: 16px;
    text-align: center;
}

.search-btn {
    width: 100%;
    margin-top: 18px;
    padding: 14px;
    border-radius: 30px;
    border: none;
    font-size: 16px;
    font-weight: 600;
    color: #fff;
    background: linear-gradient(135deg, #ff416c, #ff4b2b);
    cursor: pointer;
    transition: transform .3s, box-shadow .3s;
}

.search-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(255,75,43,.5);
}

/* ===== RESULT TABLE ===== */
.result-card {
    max-width: 95%;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 22px;
    box-shadow: 0 18px 45px rgba(0,0,0,.25);
    animation: slideUp 0.7s ease;
}

.result-card h3 {
    text-align: center;
    margin-bottom: 20px;
    color: #444;
}

.table {
    width: 100%;
    border-collapse: collapse;
}

.table th {
    background: linear-gradient(135deg, #667eea, #764ba2);
    color: #fff;
    padding: 14px;
    text-align: center;
}

.table td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

.food-row {
    background: #e8f5e9;
}

.decoration-row {
    background: #fff3e0;
}

/* ===== ANIMATIONS ===== */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(15px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>

<!-- 🔍 SEARCH SECTION -->
<div class="history-card">
    <h2>📜 Booking History</h2>

    <asp:TextBox ID="TxtMobile" runat="server"
        placeholder="Enter Mobile Number"
        MaxLength="10" 
        
    />

    <asp:Button ID="BtnSearch" runat="server"
        Text="Search Booking"
        CssClass="search-btn"
        OnClick="BtnSearch_Click" />
</div>

<!-- 📋 RESULT SECTION -->
<asp:Panel ID="PnlResult" runat="server" Visible="false" CssClass="result-card">
    <h3>📋 Your Booking Details</h3>

    <asp:GridView ID="GVHistory" runat="server"
        CssClass="table"
        AutoGenerateColumns="true"
        RowStyle-HorizontalAlign="Center" />
</asp:Panel>
</asp:Content>
