<%--   <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="FoodWebApp.Payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 281px;
        }
        .auto-style3 {
            width: 269px;
        }
        .auto-style4 {
            height: 29px;
        }
        .auto-style5 {
            width: 281px;
            height: 29px;
        }
        .auto-style6 {
            width: 269px;
            height: 29px;
        }
        .auto-style7 {
            width: 236px;
        }
        .auto-style8 {
            width: 236px;
            height: 29px;
        }
        .auto-style9 {
            height: 26px;
        }
        .auto-style10 {
            width: 281px;
            height: 26px;
        }
        .auto-style11 {
            width: 269px;
            height: 26px;
        }
        .auto-style12 {
            width: 236px;
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style9"></td>
                    <td class="auto-style10"></td>
                    <td class="auto-style11"></td>
                    <td class="auto-style12"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">
                        <asp:Label ID="Label3" runat="server" Text="Account number"></asp:Label>
                    </td>
                    <td class="auto-style7">
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Check Balance" />
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;&nbsp;</td>
                    <td class="auto-style7">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style9"></td>
                    <td class="auto-style10"></td>
                    <td class="auto-style11">
                        <asp:Label ID="Label5" runat="server" Text="Available balance" Visible="False"></asp:Label>
                    </td>
                    <td class="auto-style12">
                        <asp:Label ID="Label1" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style9">&nbsp;</td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">
                        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Payment" />
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4"></td>
                    <td class="auto-style5"></td>
                    <td class="auto-style6">
                        <asp:Label ID="Label4" runat="server" Text="New Balance"></asp:Label>
                    </td>
                    <td class="auto-style8">
                        <asp:Label ID="Label2" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style4"></td>
                    <td class="auto-style4"></td>
                    <td class="auto-style4"></td>
                    <td class="auto-style4"></td>
                    <td class="auto-style4"></td>
                    <td class="auto-style4"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style9"></td>
                    <td class="auto-style10"></td>
                    <td class="auto-style11"></td>
                    <td class="auto-style12"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                    <td class="auto-style9"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>--%>






<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="FoodWebApp.Payment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment - FoodWebApp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f7f3ed;
            color: #3b2822;
        }

        /* Header */
        .topbar {
            background: #3b2822;
            padding: 18px 40px;
        }

        .brand {
            color: #f3b33e;
            font-size: 25px;
            font-weight: bold;
        }

        /* Navigation bar */
        .navbar {
            background: #51392f;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            padding: 14px;
            gap: 35px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            transition: 0.3s;
        }

        .navbar a:hover {
            color: #f3b33e;
        }

        /* Main section */
        .page-container {
            min-height: 80vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 15px;
        }

        .payment-card {
            width: 100%;
            max-width: 650px;
            background: white;
            padding: 40px 45px;
            border-radius: 14px;
            border-top: 5px solid #f3b33e;
            box-shadow: 0 5px 25px rgba(59,40,34,0.12);
        }

        .heading {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #3b2822;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #888;
            font-size: 14px;
            margin-bottom: 35px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 40% 60%;
            align-items: center;
            gap: 10px;
            margin-bottom: 25px;
        }

        .form-row label {
            font-size: 14px;
            font-weight: bold;
        }

        .form-row input[type=text] {
            width: 100%;
            height: 43px;
            padding: 10px;
            border: 1px solid #d9cec5;
            border-radius: 7px;
            background: #faf8f5;
            font-size: 14px;
            color: #3b2822;
        }

        .form-row input:focus {
            outline: none;
            border-color: #c58b25;
            background: white;
        }

        .action-row {
            text-align: center;
            margin: 25px 0;
        }

        .custom-button {
            min-width: 180px;
            height: 45px;
            padding: 10px 20px;
            background: #3b2822;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .custom-button:hover {
            background: #f3b33e;
            color: #3b2822;
        }

        .balance-box {
            background: #faf6ed;
            border: 1px solid #eadcc3;
            border-radius: 8px;
            padding: 18px;
            margin-top: 25px;
        }

        .balance-row {
            display: grid;
            grid-template-columns: 40% 60%;
            align-items: center;
            margin: 12px 0;
        }

        .balance-row label {
            font-weight: bold;
            font-size: 14px;
        }

        .balance-value {
            color: #8a5b15;
            font-size: 18px;
            font-weight: bold;
        }

        @media(max-width: 550px) {
            .topbar {
                text-align: center;
                padding: 18px;
            }

            .navbar {
                gap: 15px;
            }

            .payment-card {
                padding: 28px 20px;
            }

            .form-row,
            .balance-row {
                grid-template-columns: 1fr;
                gap: 10px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <!-- Header -->
        <div class="topbar">
            <div class="brand">🍔 FoodWebApp</div>
        </div>

        <!-- Navigation -->
        <div class="navbar">
            <a href="UserHome.aspx">Home</a>
            <a href="Category.aspx">Menu</a>
            <a href="ViewCart1.aspx">My Orders</a>
            <a href="UserDetails.aspx">My Profile</a>
            <a href="ViewCart1.aspx">Cart</a>
            <a href="Login.aspx">Logout</a>
        </div>

        <!-- Payment Content -->
        <div class="page-container">

            <div class="payment-card">

                <div class="heading">
                    Payment Details
                </div>

                <div class="subtitle">
                    Check your account balance and complete your payment
                </div>

                <div class="form-row">
                    <asp:Label ID="Label3" runat="server"
                        Text="Account number"></asp:Label>

                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                </div>

                <div class="action-row">
                    <asp:Button ID="Button1" runat="server"
                        OnClick="Button1_Click"
                        Text="Check Balance"
                        CssClass="custom-button" />
                </div>

                <div class="balance-box">

                    <div class="balance-row">
                        <asp:Label ID="Label5" runat="server"
                            Text="Available balance" Visible="False"></asp:Label>

                        <asp:Label ID="Label1" runat="server"
                            CssClass="balance-value"></asp:Label>
                    </div>

                    <div class="action-row">
                        <asp:Button ID="Button2" runat="server"
                            OnClick="Button2_Click"
                            Text="Payment"
                            CssClass="custom-button" />
                    </div>

                    <div class="balance-row">
                        <asp:Label ID="Label4" runat="server"
                            Text="New Balance"></asp:Label>

                        <asp:Label ID="Label2" runat="server"
                            CssClass="balance-value"></asp:Label>
                    </div>

                </div>

            </div>

        </div>

    </form>
</body>
</html>
--%>



<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="FoodWebApp.Payment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment - FoodWebApp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f5f5f5;
            color: #292929;
        }

        /* Header */
        .topbar {
            background: #29201c;
            padding: 17px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .brand {
            color: #f5b942;
            font-size: 25px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }

        .secure-text {
            color: #e5ded9;
            font-size: 12px;
        }

       .navbar {
    background: #ffffff;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 17px 7%;
    border-bottom: 1px solid #e8e3df;
}

.nav-left {
    display: flex;
    align-items: center;
    gap: 40px;
}

.nav-right {
    display: flex;
    align-items: center;
}

.navbar a {
    color: #49372f;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: 0.2s;
    white-space: nowrap;
}

.navbar a:hover {
    color: #d99a26;
}

.nav-right a {
    background: #493129;
    color: white;
    padding: 10px 22px;
    border-radius: 5px;
}

.nav-right a:hover {
    background: #b77c27;
    color: white;
}

@media(max-width: 700px) {
    .navbar {
        flex-wrap: wrap;
        gap: 18px;
        justify-content: center;
    }

    .nav-left {
        flex-wrap: wrap;
        justify-content: center;
        gap: 20px;
    }
}
        /* Main content */
        .page-container {
            min-height: 78vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 45px 15px;
        }

        .payment-card {
            width: 100%;
            max-width: 540px;
            background: #ffffff;
            border: 1px solid #e9e5e2;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(0,0,0,0.06);
        }

        .card-header {
            padding: 27px 35px 23px;
            border-bottom: 1px solid #eee9e5;
        }

        .heading {
            font-size: 25px;
            font-weight: bold;
            color: #30231e;
            margin-bottom: 9px;
        }

        .subtitle {
            color: #88817c;
            font-size: 13px;
            line-height: 1.6;
        }

        .card-content {
            padding: 30px 35px;
        }

        .section-title {
            font-size: 14px;
            font-weight: bold;
            color: #49372f;
            margin-bottom: 17px;
        }

        .form-row {
            display: flex;
            flex-direction: column;
            gap: 9px;
            margin-bottom: 18px;
        }

        .form-row label {
            font-size: 13px;
            font-weight: bold;
            color: #51443e;
        }

        .form-row input[type=text] {
            width: 100%;
            height: 45px;
            padding: 0 13px;
            border: 1px solid #ded8d3;
            border-radius: 6px;
            background: #fff;
            font-size: 14px;
            color: #30231e;
            outline: none;
        }

        .form-row input[type=text]:focus {
            border-color: #c28b35;
            box-shadow: 0 0 0 3px rgba(194,139,53,0.10);
        }

        .action-row {
            text-align: center;
            margin: 20px 0;
        }

        .custom-button {
            min-width: 180px;
            height: 44px;
            padding: 0 22px;
            background: #493129;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .custom-button:hover {
            background: #b77c27;
            color: #fff;
        }

        /* Balance section */
        .balance-box {
            margin-top: 27px;
            padding: 20px;
            background: #faf8f5;
            border: 1px solid #eee5d9;
            border-radius: 8px;
        }

        .balance-heading {
            font-size: 14px;
            font-weight: bold;
            color: #49372f;
            padding-bottom: 13px;
            border-bottom: 1px solid #e9e2d9;
            margin-bottom: 15px;
        }

        .balance-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin: 14px 0;
        }

        .balance-row label {
            font-size: 13px;
            font-weight: 600;
            color: #625852;
        }

        .balance-value {
            color: #80551c;
            font-size: 17px;
            font-weight: bold;
            text-align: right;
        }

        .balance-box .action-row {
            border-top: 1px solid #e9e2d9;
            border-bottom: 1px solid #e9e2d9;
            padding: 15px 0;
            margin: 16px 0;
        }

        .payment-note {
            text-align: center;
            font-size: 11px;
            color: #99918b;
            margin-top: 18px;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 17px;
            color: #89817c;
            font-size: 12px;
            background: #ffffff;
            border-top: 1px solid #e9e5e2;
        }

        @media(max-width: 550px) {
            .topbar {
                padding: 16px;
                flex-direction: column;
                gap: 8px;
            }

            .navbar {
                gap: 17px;
                padding: 15px 8px;
            }

            .navbar a {
                font-size: 12px;
            }

            .card-header {
                padding: 23px 20px;
            }

            .card-content {
                padding: 23px 20px;
            }

            .page-container {
                padding: 25px 12px;
            }

            .balance-row {
                align-items: flex-start;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="topbar">
            <div class="brand">🍔 FoodWebApp</div>
            <div class="secure-text">Secure Payment Section</div>
        </div>

        



        <div class="navbar">

    <div class="nav-left">
        <a href="Login.aspx">Home</a>
        <a href="UserProfile.aspx">Menu</a>
        <%--<a href="ViewCart1.aspx">My Orders</a>--%>
        
        <a href="ViewCart1.aspx">Cart</a>
        <a href="Login.aspx">Logout</a>
    </div>

    <div class="nav-right">
        <a href="UserFeedback.aspx">Feedback</a>
    </div>

</div>

        <div class="page-container">

            <div class="payment-card">

                <div class="card-header">
                    <div class="heading">Payment Details</div>
                    <div class="subtitle">
                        Check your account balance and complete your payment.
                    </div>
                </div>

                <div class="card-content">

                    <div class="section-title">Account Verification</div>

                    <div class="form-row">
                        <asp:Label ID="Label3" runat="server"
                            Text="Account number"></asp:Label>

                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </div>

                    <div class="action-row">
                        <asp:Button ID="Button1" runat="server"
                            OnClick="Button1_Click"
                            Text="Check Balance"
                            CssClass="custom-button" />
                    </div>

                    <div class="balance-box">

                        <div class="balance-heading">
                            Account Balance Summary
                        </div>

                        <div class="balance-row">
                            <asp:Label ID="Label5" runat="server"
                                Text="Available balance" Visible="False"></asp:Label>

                            <asp:Label ID="Label1" runat="server"
                                CssClass="balance-value"></asp:Label>
                        </div>

                        <div class="action-row">
                            <asp:Button ID="Button2" runat="server"
                                OnClick="Button2_Click"
                                Text="Payment"
                                CssClass="custom-button" />
                        </div>

                        <div class="balance-row">

                            <asp:Label ID="Label2" runat="server"
                                CssClass="balance-value"></asp:Label>
                        </div>

                    </div>

                    <div class="payment-note">
                        Please verify your account details before proceeding.
                    </div>

                </div>
            </div>

        </div>

        <div class="footer">
            © FoodWebApp. All Rights Reserved.
        </div>

    </form>
</body>
</html>

