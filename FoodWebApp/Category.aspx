<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="FoodWebApp.Category" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
        }
        .auto-style3 {
            width: 442px;
        }
        .auto-style4 {
            height: 26px;
            width: 442px;
        }
        .auto-style5 {
            width: 133px;
        }
        .auto-style6 {
            height: 26px;
            width: 133px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Label ID="lblName" runat="server" Text="Category Name"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Label ID="lblImage" runat="server" Text="Image"></asp:Label>
                </td>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4"></td>
                <td class="auto-style6">
                    <asp:Label ID="lblDescription" runat="server" Text="Description"></asp:Label>
                </td>
                <td class="auto-style2">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"></asp:TextBox>
                </td>
                <td class="auto-style2"></td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>
                    <asp:Button ID="btninsert" runat="server" Text="insert" OnClick="btninsert_Click" />
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>
                    <asp:Label ID="Label4" runat="server" Text="Label" Visible="False"></asp:Label>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>--%>




<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="FoodWebApp.Category" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Category | FoodWeb</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f4f7fc;
            color: #172b4d;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* Modern sidebar */
        .sidebar {
            width: 245px;
            flex-shrink: 0;
            background: #142238;
            color: white;
            padding: 30px 17px;
            display: flex;
            flex-direction: column;
        }

        .logo {
            font-size: 29px;
            font-weight: 800;
            text-align: center;
            letter-spacing: -1px;
            margin: 8px 0 48px;
        }

        .logo span {
            color: #ff792f;
        }

        .menu-heading {
            color: #8e9db4;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.8px;
            margin: 0 13px 15px;
        }

        .nav-link {
            display: block;
            text-decoration: none;
            color: #bdc9dc;
            padding: 14px 13px;
            margin-bottom: 7px;
            border-radius: 10px;
            font-size: 14px;
            transition: 0.25s;
        }

        .nav-link:hover {
            background: #253650;
            color: white;
        }

        .nav-link.active {
            color: white;
            background: linear-gradient(110deg, #ff642e, #ff963b);
            box-shadow: 0 7px 18px rgba(255, 112, 48, 0.2);
        }

        .sidebar-bottom {
            margin-top: auto;
            padding: 35px 12px 15px;
            color: #8495ad;
            line-height: 1.8;
            font-size: 13px;
        }

        .sidebar-bottom strong {
            display: block;
            color: #ff934b;
            font-size: 17px;
        }

        /* Main section */
        .main {
            flex: 1;
            min-width: 0;
        }

        .topbar {
            height: 76px;
            background: white;
            border-bottom: 1px solid #e8edf5;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 35px;
        }

        .topbar h1 {
            font-size: 21px;
            font-weight: 700;
        }

        .admin {
            padding: 10px 16px;
            background: #f5f7fb;
            border-radius: 9px;
            color: #344663;
            font-size: 13px;
            font-weight: 600;
        }

        .content {
            padding: 30px 35px;
            max-width: 1500px;
            margin: auto;
        }

        .breadcrumb {
            color: #8491a7;
            font-size: 13px;
            margin-bottom: 23px;
        }

        .breadcrumb span {
            color: #ff752f;
            font-weight: 600;
        }

        /* Page banner */
        .hero {
            position: relative;
            overflow: hidden;
            background: linear-gradient(110deg, #fff0df, #fff8f0);
            border: 1px solid #ffead7;
            border-radius: 18px;
            padding: 31px 35px;
            margin-bottom: 28px;
        }

        .hero h2 {
            font-size: 31px;
            letter-spacing: -0.7px;
            margin-bottom: 9px;
        }

        .hero p {
            color: #687994;
            font-size: 14px;
            line-height: 1.8;
            max-width: 540px;
        }

        .hero-tag {
            display: inline-block;
            background: white;
            color: #f47732;
            border: 1px solid #ffe0c8;
            border-radius: 30px;
            padding: 7px 12px;
            font-size: 11px;
            font-weight: 700;
            margin-bottom: 13px;
        }

        /* Form panel */
        .form-card {
            background: white;
            border: 1px solid #e6ecf5;
            border-radius: 17px;
            padding: 32px 35px;
            box-shadow: 0 8px 28px rgba(36, 58, 92, 0.04);
        }

        .form-heading {
            padding-bottom: 24px;
            margin-bottom: 27px;
            border-bottom: 1px solid #edf1f7;
        }

        .form-heading h3 {
            font-size: 19px;
            margin-bottom: 7px;
        }

        .form-heading p {
            color: #8a96a9;
            font-size: 13px;
        }

        .form-group {
            margin-bottom: 26px;
        }

        .field-label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #30415d;
            margin-bottom: 10px;
        }

        .required {
            color: #f04438;
        }

        .input-field {
            display: block;
            width: 100%;
            border: 1px solid #dce4f0;
            background: #fff;
            border-radius: 9px;
            padding: 14px 15px;
            font-family: inherit;
            font-size: 14px;
            color: #243651;
            outline: none;
            transition: border 0.2s, box-shadow 0.2s;
        }

        .input-field:focus {
            border-color: #ff914e;
            box-shadow: 0 0 0 4px rgba(255, 135, 65, 0.10);
        }

        .input-field::placeholder {
            color: #a2adbf;
        }

        textarea.input-field {
            min-height: 125px;
            resize: vertical;
            line-height: 1.6;
        }

        input[type="file"].input-field {
            background: #fafbfe;
            padding: 10px;
        }

        .help-text {
            display: block;
            color: #8a96a9;
            font-size: 12px;
            margin-top: 9px;
        }

        /* Actions */
        .form-actions {
            border-top: 1px solid #edf1f7;
            padding-top: 24px;
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 18px;
        }

        .insert-button {
            border: none;
            border-radius: 9px;
            background: linear-gradient(110deg, #ff642e, #ff963b);
            color: white;
            padding: 14px 35px;
            min-width: 200px;
            font-family: inherit;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 6px 14px rgba(255, 112, 48, 0.18);
            transition: 0.25s;
        }

        .insert-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 9px 20px rgba(255, 112, 48, 0.25);
        }

        .status-message {
            color: #e05252;
            font-size: 13px;
        }

        .footer {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            border-top: 1px solid #e5ebf4;
            margin-top: 32px;
            padding-top: 22px;
            color: #8290a7;
            font-size: 12px;
        }

        @media (max-width: 800px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 18px;
            }

            .logo {
                margin: 5px 0 22px;
            }

            .sidebar-bottom {
                display: none;
            }

            .content {
                padding: 22px 16px;
            }

            .topbar {
                height: 65px;
                padding: 0 18px;
            }

            .hero {
                padding: 25px 22px;
            }

            .hero h2 {
                font-size: 26px;
            }

            .form-card {
                padding: 24px 19px;
            }
        }

        @media (max-width: 450px) {
            .topbar h1 {
                font-size: 17px;
            }

            .admin {
                font-size: 11px;
                padding: 9px;
            }

            .insert-button {
                width: 100%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="layout">

            <aside class="sidebar">

                <div class="logo">Food<span>Web</span></div>

                <div class="menu-heading">MAIN MENU</div>

                <a href="AdminProfile.aspx" class="nav-link">
                    &#8962; &nbsp; Dashboard
                </a>

                <div class="menu-heading">MANAGEMENT</div>

                <a href="Category.aspx" class="nav-link active">
                    &#9635; &nbsp; Add Category
                </a>

                <a href="Product.aspx" class="nav-link">
                    &#127828; &nbsp; Add Product
                </a>

                <a href="EditCategory.aspx" class="nav-link">
                    &#9998; &nbsp; Edit Category
                </a>

                <a href="EditProduct.aspx" class="nav-link">
                    &#128722; &nbsp; Edit Product
                </a>

                <div class="sidebar-bottom">
                    MADE FOR YOUR KITCHEN
                    <strong>Fresh Food.</strong>
                    Better Management.
                </div>

            </aside>

            <main class="main">

                <header class="topbar">
                    <h1>Category Management</h1>
                    <div class="admin">&#9679; &nbsp; Administrator</div>
                </header>

                <div class="content">

                    <div class="breadcrumb">
                        Dashboard &nbsp; / &nbsp;
                        <span>Add Category</span>
                    </div>

                    <section class="hero">
                        <div class="hero-tag">MENU MANAGEMENT</div>
                        <h2>Add Category</h2>
                        <p>
                            Create a new food category to organize your menu
                            and make it easier for customers to browse.
                        </p>
                    </section>

                    <section class="form-card">

                        <div class="form-heading">
                            <h3>Category Information</h3>
                            <p>Enter the details for your new category below.</p>
                        </div>

                        <div class="form-group">
                            <asp:Label ID="lblName"
                                runat="server"
                                Text="Category Name "
                                AssociatedControlID="txtName"
                                CssClass="field-label">
                            </asp:Label>

                            <asp:TextBox ID="txtName"
                                runat="server"
                                CssClass="input-field"
                                placeholder="Enter category name...">
                            </asp:TextBox>
                        </div>

                        <div class="form-group">
                            <asp:Label ID="lblImage"
                                runat="server"
                                Text="Category Image"
                                AssociatedControlID="FileUpload1"
                                CssClass="field-label">
                            </asp:Label>

                            <asp:FileUpload ID="FileUpload1"
                                runat="server"
                                CssClass="input-field" />

                            <span class="help-text">
                                Select an image from your computer for this category.
                            </span>
                        </div>

                        <div class="form-group">
                            <asp:Label ID="lblDescription"
                                runat="server"
                                Text="Description"
                                AssociatedControlID="txtDescription"
                                CssClass="field-label">
                            </asp:Label>

                            <asp:TextBox ID="txtDescription"
                                runat="server"
                                TextMode="MultiLine"
                                Rows="5"
                                CssClass="input-field"
                                placeholder="Write a short description...">
                            </asp:TextBox>
                        </div>

                        <div class="form-actions">

                            <asp:Button ID="btninsert"
                                runat="server"
                                Text="＋  Insert Category"
                                OnClick="btninsert_Click"
                                CssClass="insert-button" />

                            <asp:Label ID="Label4"
                                runat="server"
                                Text="Label"
                                Visible="False"
                                CssClass="status-message">
                            </asp:Label>

                        </div>

                    </section>

                    <footer class="footer">
                        <span>© 2026 FoodWebApp | Admin Panel</span>
                        <span>Fresh Food. Happy Customers.</span>
                    </footer>

                </div>

            </main>

        </div>

    </form>
</body>
</html>
