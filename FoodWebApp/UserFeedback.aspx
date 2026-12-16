<%--<%@ Page Title="" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="UserFeedback.aspx.cs" Inherits="FoodWebApp.UserFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 393px;
        }
        .auto-style3 {
            width: 329px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <table class="auto-style1">
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label1" runat="server" Text="Enter product id "></asp:Label>
                &nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
&nbsp;&nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label2" runat="server" Text="Enter the Feedback message"></asp:Label>
                &nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp; &nbsp;<asp:TextBox ID="TextBox2" runat="server" Height="77px" TextMode="MultiLine" Width="242px"></asp:TextBox>
            </td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button1" runat="server" Font-Bold="True" OnClick="Button1_Click" Text="Submit" />
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label3" runat="server" Text="Label" Visible="False"></asp:Label>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>




<%@ Page Title="" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="UserFeedback.aspx.cs" Inherits="FoodWebApp.UserFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .feedback-page {
            min-height: 75vh;
            padding: 45px 15px;
            background: #f7f3ed;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .feedback-card {
            width: 100%;
            max-width: 600px;
            background: #ffffff;
            padding: 38px 42px;
            border-radius: 12px;
            border-top: 5px solid #f3b33e;
            box-shadow: 0 6px 25px rgba(59,40,34,0.10);
        }

        .feedback-heading {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #3b2822;
            margin-bottom: 10px;
        }

        .feedback-subtitle {
            text-align: center;
            font-size: 14px;
            color: #888;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .feedback-group {
            margin-bottom: 23px;
        }

        .feedback-group label {
            display: block;
            font-size: 14px;
            font-weight: bold;
            color: #49372f;
            margin-bottom: 10px;
        }

        .feedback-input {
            width: 100%;
            height: 45px;
            padding: 10px 13px;
            border: 1px solid #ded5cc;
            border-radius: 6px;
            font-size: 14px;
            background: #fcfbf9;
            color: #3b2822;
            outline: none;
        }

        .feedback-textarea {
            width: 100%;
            height: 125px;
            padding: 13px;
            border: 1px solid #ded5cc;
            border-radius: 6px;
            font-size: 14px;
            background: #fcfbf9;
            color: #3b2822;
            resize: vertical;
            font-family: Arial, Helvetica, sans-serif;
            outline: none;
        }

        .feedback-input:focus,
        .feedback-textarea:focus {
            border-color: #c58b25;
            background: #ffffff;
        }

        .submit-section {
            text-align: center;
            margin-top: 28px;
        }

        .submit-button {
            background: #3b2822;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 13px 45px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .submit-button:hover {
            background: #c58b25;
            color: #ffffff;
        }

        .feedback-message {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            font-weight: bold;
            color: #cc0000;
        }

        .bottom-note {
            text-align: center;
            color: #999;
            font-size: 12px;
            margin-top: 22px;
        }

        @media(max-width:600px) {
            .feedback-card {
                padding: 28px 20px;
            }

            .feedback-heading {
                font-size: 24px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="feedback-page">

        <div class="feedback-card">

            <div class="feedback-heading">
                Share Your Feedback
            </div>

            <div class="feedback-subtitle">
                We value your experience. Help us serve you better!
            </div>

            <div class="feedback-group">

                <asp:Label ID="Label1" runat="server"
                    Text="Enter product id">
                </asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="feedback-input">
                </asp:TextBox>

            </div>


            <div class="feedback-group">

                <asp:Label ID="Label2" runat="server"
                    Text="Enter the Feedback message">
                </asp:Label>

                <asp:TextBox ID="TextBox2" runat="server"
                    TextMode="MultiLine"
                    CssClass="feedback-textarea">
                </asp:TextBox>

            </div>


            <div class="submit-section">

                <asp:Button ID="Button1" runat="server"
                    Font-Bold="True"
                    OnClick="Button1_Click"
                    Text="Submit"
                    CssClass="submit-button" />

            </div>


            <asp:Label ID="Label3" runat="server"
                Text="Label"
                Visible="False"
                CssClass="feedback-message">
            </asp:Label>


            <div class="bottom-note">
                Your feedback helps us improve our service.
            </div>

        </div>

    </div>

</asp:Content>

