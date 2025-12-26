<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Veg.aspx.cs" Inherits="CateringApp.Veg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <style>
        .item-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            width: 80%;
            margin: 30px auto;
        }
        .food-card {
            background: white;
            padding: 18px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.25);
            transition: .3s;
        }
        .food-card:hover {
            transform: translateY(-5px);
        }
        .chk {
            font-size: 18px;
            font-weight: bold;
        }
        .book-btn {
            display: block;
            margin: 30px auto;
            background: #ff5722;
            border: none;
            padding: 12px 30px;
            color: #fff;
            border-radius: 10px;
            cursor: pointer;
            font-size: 18px;
        }
        .book-btn:hover {
            background: #e64a19;
            cursor: pointer;
        }
    </style>

    <h2 style="text-align:center;">Select Food Items</h2>

    <div class="item-grid">
        <asp:Repeater ID="RptFoods" runat="server">
            <ItemTemplate>
                <div class="food-card">
                    <asp:CheckBox ID="ChkFood" runat="server" Text='<%# Eval("Food") %>'
                        CssClass="chk" required/>
                    <asp:HiddenField ID="HF_Id" runat="server" Value='<%# Eval("Id") %>' />
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <asp:Button ID="BtnBook" runat="server" Text="Book Now" CssClass="book-btn" OnClick="BtnBook_Click" />

</asp:Content>
