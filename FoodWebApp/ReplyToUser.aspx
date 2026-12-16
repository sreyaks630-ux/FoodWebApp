
<%@ Page Title="Reply to Customer" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ReplyToUser.aspx.cs" Inherits="FoodWebApp.ReplyToUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        /* Main form container */
        .reply-container {
            max-width: 750px;
            margin: 40px auto;
            padding: 35px;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.10);
            font-family: Arial, sans-serif;
        }

        /* Form heading */
        .reply-title {
            display: block;
            text-align: center;
            color: #3b2822;
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 30px;
        }

        /* Each form field */
        .form-group {
            margin-bottom: 22px;
        }

        .field-label {
            display: block;
            font-size: 15px;
            font-weight: bold;
            color: #3b2822;
            margin-bottom: 9px;
        }

        /* Textboxes */
        .form-control {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;
            border: 1px solid #d6cec8;
            border-radius: 6px;
            font-size: 14px;
            background-color: #fafafa;
            outline: none;
        }

        .form-control:focus {
            border-color: #8b5e4b;
            background-color: #ffffff;
        }

        /* Reply message textbox */
        .reply-message {
            min-height: 150px;
            resize: vertical;
        }

        /* Send button */
        .send-btn {
            background-color: #3b2822;
            color: white;
            border: none;
            padding: 13px 30px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .send-btn:hover {
            background-color: #68483b;
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="Panel1" runat="server" CssClass="reply-container">

        <asp:Label ID="Label5" runat="server"
            Text="Reply to Customer"
            CssClass="reply-title">
        </asp:Label>

        <div class="form-group">

            <asp:Label ID="Label1" runat="server"
                Text="From"
                CssClass="field-label">
            </asp:Label>

            <asp:TextBox ID="txtadmin" runat="server"
                CssClass="form-control"></asp:TextBox>

        </div>


        <div class="form-group">

    <asp:Label ID="Label2" runat="server"
        Text="To"
        CssClass="field-label">
    </asp:Label>

    <asp:Label ID="Label6" runat="server"
        Text="Customer Name"
        CssClass="field-label">
    </asp:Label>

    <asp:TextBox ID="txtname" runat="server"
        CssClass="form-control"></asp:TextBox>

    <br />

    <asp:Label ID="Label7" runat="server"
        Text="Customer Email"
        CssClass="field-label">
    </asp:Label>

    <asp:TextBox ID="txtuser" runat="server"
        CssClass="form-control"></asp:TextBox>

</div>


        <div class="form-group">

            <asp:Label ID="Label3" runat="server"
                Text="Subject"
                CssClass="field-label">
            </asp:Label>

            <asp:TextBox ID="txtsub" runat="server"
                CssClass="form-control"></asp:TextBox>

        </div>


        <div class="form-group">

            <asp:Label ID="Label4" runat="server"
                Text="Reply Message"
                CssClass="field-label">
            </asp:Label>

            <asp:TextBox ID="txtrplymsg" runat="server"
                TextMode="MultiLine"
                CssClass="form-control reply-message"></asp:TextBox>

        </div>


        <asp:Button ID="btnEmail" runat="server"
            Text="Send Email"
            CssClass="send-btn" OnClick="Button1_Click1" />


        <br /><br />

<asp:Label ID="Label9" runat="server"
    CssClass="field-label" Visible="False"></asp:Label>
    </asp:Panel>

</asp:Content>
