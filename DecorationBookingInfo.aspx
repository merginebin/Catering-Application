<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DecorationBookingInfo.aspx.cs" Inherits="CateringApp.DecorationBookingInfo" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <style>
        .form-wrapper {
            max-width: 650px;
            margin: 40px auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 25px;
            box-shadow: 0px 10px 35px rgba(0,0,0,0.2);
            animation: fadeInUp 0.9s ease;
        }

        h2 {
            font-size: 30px;
            font-weight: bold;
            color: #ff6600;
            text-transform: uppercase;
            margin-bottom: 20px;
        }

        .label {
            font-weight: 600;
            color: #444;
            margin-top: 12px;
            display: block;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border-radius: 12px;
            border: 2px solid #ff9933;
            font-size: 16px;
            outline: none;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: #ff6600;
            box-shadow: 0 0 8px rgba(255,102,0,0.5);
        }

        #TxtCost {
            background: #f4f4f4;
            cursor: not-allowed;
            font-weight: bold;
            color: #333;
        }

        .book-btn {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            background: linear-gradient(45deg, #ff6600, #ff3300);
            color: #fff;
            font-size: 20px;
            border: none;
            border-radius: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            letter-spacing: 1px;
        }

        .book-btn:hover {
            background: linear-gradient(45deg, #ff3300, #cc0000);
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(255,0,0,0.4);
        }

        /* Smooth animation */
        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(40px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        /* Decoration Label Style */
        #LblDecoration {
            font-size: 18px;
            font-weight: bold;
            color: #ff3300;
            display: inline-block;
            margin-bottom: 18px;
        }

    </style>

        <div class="form-wrapper">
        <h2 style="text-align:center; margin-bottom:20px;">Book Decoration</h2>

  

        <label class="label">Name</label>
        <asp:TextBox ID="TxtName" runat="server" CssClass="form-control" required="required" />

        <label class="label">Mobile</label>
        <asp:TextBox ID="TxtMobile" runat="server" CssClass="form-control" TextMode="Number"
            required="required" MaxLength="10" />

        <label class="label">Email</label>
        <asp:TextBox ID="TxtEmail" runat="server" TextMode="Email" CssClass="form-control" required="required" />

        <label class="label">Location</label>
        <asp:TextBox ID="TxtLocation" runat="server" CssClass="form-control" required="required" />

        <label class="label">Event Date</label>
        <asp:TextBox ID="TxtEventDate" runat="server" TextMode="Date" CssClass="form-control" required="required" />

        <label class="label">Event Time</label>
        <asp:DropDownList ID="DDL_EventTime" runat="server" CssClass="form-control" va>
            <asp:ListItem>---Select Eventtime-----</asp:ListItem>
            <asp:ListItem>Morning</asp:ListItem>
            <asp:ListItem>Evening</asp:ListItem>
        </asp:DropDownList>
          
        <label class="label">Occasion</label>
        <asp:DropDownList ID="DDL_Occasion" runat="server" CssClass="form-control" required="required" />

        <asp:Button ID="BtnSubmit" runat="server" Text="Confirm Booking" CssClass="btn book-btn"
            OnClick="BtnSubmit_Click" />
    </div>
   
</asp:Content>
