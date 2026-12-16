<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="FoodWebApp.AdminProfile" %>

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
            width: 435px;
        }
        .auto-style4 {
            height: 26px;
            width: 435px;
        }
        .auto-style5 {
            width: 214px;
        }
        .auto-style6 {
            height: 26px;
            width: 214px;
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
                <td class="auto-style5">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4"></td>
                <td class="auto-style6"></td>
                <td class="auto-style2"></td>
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
                <td class="auto-style5">
                    <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/Category.aspx">Add Category</asp:LinkButton>
                </td>
                <td>
                    <asp:LinkButton ID="LinkButton2" runat="server" PostBackUrl="~/Product.aspx">Add Product</asp:LinkButton>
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
                    <asp:LinkButton ID="LinkButton3" runat="server" PostBackUrl="~/EditCategory.aspx">Edit Category</asp:LinkButton>
                </td>
                <td>
                    <asp:LinkButton ID="LinkButton4" runat="server" PostBackUrl="~/EditProduct.aspx">Edit Product</asp:LinkButton>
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





<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="FoodWebApp.AdminProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - FoodWebApp</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f4f6fa;
            color: #263247;
        }

        .main-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: #202b3c;
            padding: 35px 20px;
            flex-shrink: 0;
        }

        .logo {
            color: white;
            font-size: 27px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 45px;
        }

        .logo span {
            color: #ff8c42;
        }

        .menu-heading {
            color: #9ba9bb;
            font-size: 11px;
            letter-spacing: 2px;
            margin: 25px 10px 15px;
        }

        .sidebar .nav-link {
            display: block;
            color: #e4eaf2;
            text-decoration: none;
            padding: 14px 15px;
            margin-bottom: 10px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            background: #ff8c42;
            color: white;
        }

        /* Content */
        .content {
            flex: 1;
            padding: 35px 45px;
            min-width: 0;
        }

        .topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 35px;
        }

        .topbar h2 {
            font-size: 26px;
        }

        .admin-label {
            background: white;
            padding: 12px 18px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.04);
        }

        /* Welcome banner */
        .welcome {
            background: linear-gradient(120deg, #ff984f, #ff602e);
            color: white;
            padding: 35px;
            border-radius: 16px;
            margin-bottom: 35px;
            box-shadow: 0 8px 22px rgba(255,110,55,0.15);
        }

        .welcome h1 {
            font-size: 29px;
            margin-bottom: 12px;
        }

        .welcome p {
            font-size: 15px;
            line-height: 1.7;
        }

        .section-title {
            font-size: 21px;
            margin-bottom: 22px;
        }

        /* Cards */
        .card-container {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 24px;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 15px;
            border: 1px solid #edf0f5;
            box-shadow: 0 5px 18px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.08);
        }

        .card-icon {
            width: 55px;
            height: 55px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 27px;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        .orange {
            background: #fff0e4;
        }

        .green {
            background: #e5f8ed;
        }

        .blue {
            background: #e7efff;
        }

        .purple {
            background: #f1e9ff;
        }

        .card h3 {
            font-size: 19px;
            margin-bottom: 10px;
        }

        .card p {
            color: #7b8594;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 22px;
        }

        /* Original LinkButtons */
        .action-link {
            display: inline-block;
            background: #202b3c;
            color: white !important;
            text-decoration: none;
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .action-link:hover {
            background: #ff8c42;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            color: #8a94a3;
            font-size: 13px;
        }

        @media (max-width: 768px) {
            .main-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 22px;
            }

            .logo {
                margin-bottom: 20px;
            }

            .content {
                padding: 25px 18px;
            }

            .card-container {
                grid-template-columns: 1fr;
            }

            .welcome h1 {
                font-size: 24px;
            }

            .topbar h2 {
                font-size: 21px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="main-container">

            <!-- Sidebar -->
            <aside class="sidebar">

                <div class="logo">Food<span>Web</span></div>

                <div class="menu-heading">MAIN MENU</div>

                <a href="AdminProfile.aspx" class="nav-link active">
                    🏠 Dashboard
                </a>

                <div class="menu-heading">MANAGEMENT</div>

                <a href="Category.aspx" class="nav-link">
                    📂 Add Category
                </a>

                <a href="Product.aspx" class="nav-link">
                    🍔 Add Product
                </a>

                <a href="EditCategory.aspx" class="nav-link">
                    ✏️ Edit Category
                </a>

                <a href="EditProduct.aspx" class="nav-link">
                    🛍️ Edit Product
                </a>

            </aside>

            <!-- Main Content -->
            <main class="content">

                <div class="topbar">
                    <h2>Admin Dashboard</h2>
                    <div class="admin-label">👤 Administrator</div>
                </div>

                <div class="welcome">
                    <h1>Welcome Back, Admin! 👋</h1>
                    <p>
                        Manage your food ordering website from one place.
                        Add categories, manage products, and update your menu
                        using the options below.
                    </p>
                </div>

                <h2 class="section-title">Manage Your Store</h2>

                <div class="card-container">

                    <!-- Add Category -->
                    <div class="card">
                        <div class="card-icon orange">📂</div>
                        <h3>Add Category</h3>
                        <p>
                            Create new food categories to organize your menu.
                        </p>

                        <asp:LinkButton ID="LinkButton1"
                            runat="server"
                            CssClass="action-link"
                            PostBackUrl="~/Category.aspx">
                            Add Category →
                        </asp:LinkButton>
                    </div>

                    <!-- Add Product -->
                    <div class="card">
                        <div class="card-icon green">🍔</div>
                        <h3>Add Product</h3>
                        <p>
                            Add new food products to your online menu.
                        </p>

                        <asp:LinkButton ID="LinkButton2"
                            runat="server"
                            CssClass="action-link"
                            PostBackUrl="~/Product.aspx">
                            Add Product →
                        </asp:LinkButton>
                    </div>

                    <!-- Edit Category -->
                    <div class="card">
                        <div class="card-icon blue">✏️</div>
                        <h3>Edit Category</h3>
                        <p>
                            Update existing food category information.
                        </p>

                        <asp:LinkButton ID="LinkButton3"
                            runat="server"
                            CssClass="action-link"
                            PostBackUrl="~/EditCategory.aspx">
                            Edit Category →
                        </asp:LinkButton>
                    </div>

                    <!-- Edit Product -->
                    <div class="card">
                        <div class="card-icon purple">🛍️</div>
                        <h3>Edit Product</h3>
                        <p>
                            Modify existing product details and menu information.
                        </p>

                        <asp:LinkButton ID="LinkButton4"
                            runat="server"
                            CssClass="action-link"
                            PostBackUrl="~/EditProduct.aspx">
                            Edit Product →
                        </asp:LinkButton>
                    </div>


                    
<!-- View User Feedback -->
<div class="card">
    <div class="card-icon orange">💬</div>
    <h3>View User Feedback</h3>
    <p>
        Check feedback and suggestions submitted by users.
    </p>

    <asp:LinkButton ID="LinkButton5"
        runat="server"
        CssClass="action-link"
        PostBackUrl="~/AdminViewFeedback.aspx">
        View Feedback →
    </asp:LinkButton>
</div>

<!-- View Registered Users -->
<div class="card">
    <div class="card-icon green">👥</div>
    <h3>Registered Users</h3>
    <p>
        View details of all registered users.
    </p>

    <asp:LinkButton ID="LinkButton6"
        runat="server"
        CssClass="action-link"
        PostBackUrl="~/ViewRegisteredUsers.aspx">
        View Users →
    </asp:LinkButton>
</div>

<!-- View Paid Products -->
<div class="card">
    <div class="card-icon green">💳</div>
    <h3>Paid Products</h3>
    <p>
        View details of all paid orders.
    </p>

    <asp:LinkButton ID="LinkButton7"
        runat="server"
        CssClass="action-link"
        PostBackUrl="~/ViewPaidProducts.aspx">
        View Paid Products →
    </asp:LinkButton>
</div>



                </div>

                <div class="footer">
                    © 2026 FoodWebApp | Admin Panel
                </div>

            </main>

        </div>

    </form>
</body>
</html>
