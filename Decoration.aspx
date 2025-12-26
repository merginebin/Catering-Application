<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Decoration.aspx.cs" Inherits="CateringApp.Decoration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<style>
        .decor-container {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            margin-top: 30px;
        }
        .decor-card {
            width: 22%;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            padding: 10px;
            transition: 0.3s;
            cursor: pointer;
        }
        .decor-card:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        }
        .decor-img {
            width: 100%;
            height: 180px;
            border-radius: 10px;
            object-fit: cover;
        }
        .decor-title {
            text-align: center;
            font-size: 18px;
            font-weight: bold;
            margin-top: 10px;
        }
        .decor-cost {
            text-align: center;
            font-size: 16px;
            color: green;
        }
    </style>

    <div class="decor-container">

        <!-- DECORATION 1 -->
        <div class="decor-card" onclick="location.href='DecorationDetails.aspx?id=1'">
            <img src="Images/Decoration/Decoration1.jpg" class="decor-img" />
            <div class="decor-title"><asp:Label ID="LblName1" runat="server" Text=""></asp:Label></div>
            <div class="decor-cost">₹ <asp:Label ID="LblCost1" runat="server" Text=""></asp:Label></div>
        </div>

        <!-- DECORATION 2 -->
        <div class="decor-card" onclick="location.href='DecorationDetails.aspx?id=2'">
            <img src="Images/Decoration/Decoration2.jpg" class="decor-img" />
            <div class="decor-title"><asp:Label ID="LblName2" runat="server" Text=""></asp:Label></div>
            <div class="decor-cost">₹ <asp:Label ID="LblCost2" runat="server" Text=""></asp:Label></div>
        </div>

        <!-- DECORATION 3 -->
        <div class="decor-card" onclick="location.href='DecorationDetails.aspx?id=3'">
            <img src="Images/Decoration/Decoration3.jpg" class="decor-img" />
            <div class="decor-title"><asp:Label ID="LblName3" runat="server" Text=""></asp:Label></div>
            <div class="decor-cost">₹ <asp:Label ID="LblCost3" runat="server" Text=""></asp:Label></div>
        </div>

        <!-- DECORATION 4 -->
        <div class="decor-card" onclick="location.href='DecorationDetails.aspx?id=4'">
            <img src="Images/Decoration/Decoration4.jpg" class="decor-img" />
            <div class="decor-title"><asp:Label ID="LblName4" runat="server" Text=""></asp:Label></div>
            <div class="decor-cost">₹ <asp:Label ID="LblCost4" runat="server" Text=""></asp:Label></div>
        </div>

    </div>

</asp:Content>
