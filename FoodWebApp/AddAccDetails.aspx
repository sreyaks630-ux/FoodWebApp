<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddAccDetails.aspx.cs" Inherits="FoodWebApp.AddAccDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 806px;
        }
        .auto-style3 {
            width: 213px;
        }
        .auto-style6 {
            height: 26px;
        }
        .auto-style7 {
            width: 213px;
            height: 26px;
        }
        .auto-style8 {
            width: 806px;
            height: 26px;
        }
        .auto-style11 {
            height: 26px;
            width: 262px;
        }
        .auto-style12 {
            width: 262px;
        }
        .auto-style13 {
            height: 26px;
            width: 258px;
        }
        .auto-style14 {
            width: 258px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; &nbsp;<asp:Label ID="Label1" runat="server" Text="Account Details"></asp:Label>
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">
                    &nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">
                    <table class="auto-style1">
                        <tr>
                            <td class="auto-style13">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label2" runat="server" Text="Account Holder Name"></asp:Label>
                                &nbsp;</td>
                            <td class="auto-style11">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                                &nbsp;</td>
                            <td class="auto-style6">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter the Name" ControlToValidate="TextBox1" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label3" runat="server" Text="Account Type"></asp:Label>
                                &nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:DropDownList ID="DropDownList1" runat="server" Width="170px">
                                    <asp:ListItem Selected="True">saving account</asp:ListItem>
                                    <asp:ListItem>salary account</asp:ListItem>
                                    <asp:ListItem>joint account</asp:ListItem>
                                </asp:DropDownList>
                                &nbsp;</td>
                            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="please select one" ControlToValidate="DropDownList1" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label4" runat="server" Text="Account Number"></asp:Label>
                                &nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:TextBox ID="TextBox2" runat="server" OnTextChanged="TextBox2_TextChanged" AutoPostBack="True"></asp:TextBox>
                                &nbsp;</td>
                            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Account Number" ControlToValidate="TextBox2" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label6" runat="server" Text="Label" Visible="False" ForeColor="#CC0000"></asp:Label>
                                &nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style13"></td>
                            <td class="auto-style11"></td>
                            <td class="auto-style6"></td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Label ID="Label5" runat="server" Text="Account Balance"></asp:Label>
                                &nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                                &nbsp;</td>
                            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox3" ErrorMessage="Enter account balance" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add" Width="135px" />
                                &nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style14">&nbsp;</td>
                            <td class="auto-style12">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                    </table>
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style6"></td>
                <td class="auto-style7"></td>
                <td class="auto-style8"></td>
                <td class="auto-style6"></td>
                <td class="auto-style6"></td>
            </tr>
            <tr>
                <td class="auto-style6"></td>
                <td class="auto-style7"></td>
                <td class="auto-style8"></td>
                <td class="auto-style6"></td>
                <td class="auto-style6"></td>
            </tr>
            <tr>
                <td class="auto-style6"></td>
                <td class="auto-style7"></td>
                <td class="auto-style8"></td>
                <td class="auto-style6"></td>
                <td class="auto-style6"></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>--%>



<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AddAccDetails.aspx.cs"
    Inherits="FoodWebApp.AddAccDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Account Details - FoodWebApp</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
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

        .header {
            background: #3b2822;
            padding: 22px;
            text-align: center;
        }

        .header h2 {
            color: #f3b33e;
            margin: 0;
            font-size: 27px;
        }

        .page-container {
            min-height: 85vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 35px 15px;
        }

        .account-card {
            width: 100%;
            max-width: 620px;
            background: white;
            padding: 38px 45px;
            border-radius: 14px;
            border-top: 5px solid #f3b33e;
            box-shadow: 0 5px 25px rgba(59,40,34,0.12);
        }

        .heading {
            text-align: center;
            margin-bottom: 8px;
        }

        .heading span {
            font-size: 28px;
            font-weight: bold;
            color: #3b2822;
        }

        .subtitle {
            text-align: center;
            color: #888;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 40% 60%;
            align-items: start;
            gap: 10px;
            margin-bottom: 22px;
        }

        .form-row label {
            font-size: 14px;
            font-weight: bold;
            padding-top: 12px;
        }

        .form-row input[type=text],
        .form-row select {
            width: 100%;
            height: 43px;
            padding: 10px;
            border: 1px solid #d9cec5;
            border-radius: 7px;
            background: #faf8f5;
            font-size: 14px;
            color: #3b2822;
        }

        .form-row input:focus,
        .form-row select:focus {
            outline: none;
            border-color: #c58b25;
            background: white;
        }

        .form-row span {
            display: block;
            color: #cc0000;
            font-size: 12px;
            margin-top: 5px;
        }

        .form-row .account-message {
            color: #cc0000;
            font-weight: bold;
        }

        .button-row {
            margin-top: 30px;
            text-align: center;
        }

        .add-button {
            width: 180px !important;
            height: 46px;
            background: #3b2822;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .add-button:hover {
            background: #f3b33e;
            color: #3b2822;
        }

        @media(max-width:550px) {
            .account-card {
                padding: 28px 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 8px;
            }

            .form-row label {
                padding-top: 0;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">






        <div class="header">
            <h2>🍔 FoodWebApp</h2>
        </div>








        <div class="page-container">

            <div class="account-card">

                <div class="heading">
                    <asp:Label ID="Label1" runat="server"
                        Text="Account Details"></asp:Label>
                </div>

                <div class="subtitle">
                    Add your bank account information
                </div>

                <div class="form-row">
                    <asp:Label ID="Label2" runat="server"
                        Text="Account Holder Name"></asp:Label>

                    <div>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="RequiredFieldValidator1"
                            runat="server"
                            ErrorMessage="Enter the Name"
                            ControlToValidate="TextBox1"
                            ForeColor="#CC0000">
                        </asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="Label3" runat="server"
                        Text="Account Type"></asp:Label>

                    <div>
                        <asp:DropDownList ID="DropDownList1"
                            runat="server" Width="170px">
                            <asp:ListItem Selected="True">saving account</asp:ListItem>
                            <asp:ListItem>salary account</asp:ListItem>
                            <asp:ListItem>joint account</asp:ListItem>
                        </asp:DropDownList>

                        <asp:RequiredFieldValidator
                            ID="RequiredFieldValidator2"
                            runat="server"
                            ErrorMessage="please select one"
                            ControlToValidate="DropDownList1"
                            ForeColor="#CC0000">
                        </asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="Label4" runat="server"
                        Text="Account Number"></asp:Label>

                    <div>
                        <asp:TextBox ID="TextBox2" runat="server"
                            OnTextChanged="TextBox2_TextChanged"
                            AutoPostBack="True">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="RequiredFieldValidator3"
                            runat="server"
                            ErrorMessage="Enter Account Number"
                            ControlToValidate="TextBox2"
                            ForeColor="#CC0000">
                        </asp:RequiredFieldValidator>

                        <asp:Label ID="Label6" runat="server"
                            Text="Label"
                            Visible="False"
                            ForeColor="#CC0000"
                            CssClass="account-message">
                        </asp:Label>
                    </div>
                </div>

                <div class="form-row">
                    <asp:Label ID="Label5" runat="server"
                        Text="Account Balance"></asp:Label>

                    <div>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="RequiredFieldValidator4"
                            runat="server"
                            ControlToValidate="TextBox3"
                            ErrorMessage="Enter account balance"
                            ForeColor="#CC0000">
                        </asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="button-row">
                    <asp:Button ID="Button1" runat="server"
                        OnClick="Button1_Click"
                        Text="Add"
                        Width="135px"
                        CssClass="add-button" />
                    <div class="button-row">

                        <br />

    <asp:Button ID="Button3" runat="server"
        Text="Payment"
        Width="180px"
        CssClass="add-button"
        PostBackUrl="~/Payment.aspx" OnClick="Button3_Click" />

</div>

                </div>

            </div>

        </div>

    </form>
</body>
</html>

