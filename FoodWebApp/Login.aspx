<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FoodWebApp.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    /*.auto-style1 {
            width: 429px;
        }
    .auto-style2 {
        width: 429px;
        height: 36px;
    }
    .auto-style3 {
        height: 36px;
    }
    .auto-style4 {
        width: 139px;
    }
    .auto-style5 {
        height: 36px;
        width: 139px;
    }
        .auto-style7 {
            width: 358px;
            border-collapse: collapse;
        }
        .auto-style8 {
            width: 358px;
            height: 36px;
        }
        .auto-style9 {
            width: 49px;
            height: 26px;
        }
        .auto-style10 {
            width: 49px;
            height: 36px;
        }*/


    
/* Login form container */
.login-container {
    width: 400px;
    margin: 50px auto;
    padding: 30px;
    background-color: #ffffff;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
}

/* Username and Password labels */
.login-label {
    display: block;
    font-size: 16px;
    font-weight: bold;
    color: #333333;
    margin-bottom: 8px;
}

/* Username and Password textboxes */
.login-input {
    width: 100%;
    padding: 10px;
    border: 1px solid #cccccc;
    border-radius: 6px;
    font-size: 15px;
    box-sizing: border-box;
    outline: none;
    margin-bottom: 20px;
}

/* Textbox focus effect */
.login-input:focus {
    border-color: #007bff;
    box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
}

/* Login button */
.login-button {
    width: 100%;
    padding: 12px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
}

.login-button:hover {
    background-color: #0056b3;
}





    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  



    
<div class="login-container">

    <asp:Label ID="lblTitle" runat="server"
        Text="Login"
        Font-Size="X-Large"
        Font-Bold="True">
    </asp:Label>

    <br /><br />

    <asp:Label ID="lblUsername" runat="server"
        Text="Username"
        CssClass="login-label">
    </asp:Label>

    <asp:TextBox ID="txtUsername" runat="server"
        CssClass="login-input"
        placeholder="Enter your username">
    </asp:TextBox>

    <asp:Label ID="lblPassword" runat="server"
        Text="Password"
        CssClass="login-label">
    </asp:Label>

    <asp:TextBox ID="txtPassword" runat="server"
        TextMode="Password"
        CssClass="login-input"
        placeholder="Enter your password">
    </asp:TextBox>

    <asp:Label ID="Label1" runat="server" Text="label" Visible="False"></asp:Label>
<br /><br />

    <asp:Button ID="btnLogin" runat="server"
        Text="Login"
        CssClass="login-button"
        OnClick="Button1_Click" />

</div>



</asp:Content>
