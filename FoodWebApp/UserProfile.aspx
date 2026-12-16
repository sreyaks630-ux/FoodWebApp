<%@ Page Title="Menu" Language="C#"
    MasterPageFile="~/UserMaster.Master"
    AutoEventWireup="true"
    CodeBehind="UserProfile.aspx.cs"
    Inherits="FoodWebApp.UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head"
    runat="server">

    <style>
        .heading {
            text-align: center;
            font-size: 32px;
            color: #3b2822;
            margin-top: 10px;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        .category-list {
            width: 100%;
        }

        .category-card {
            background-color: white;
            border-radius: 12px;
            padding: 15px;
            margin: 12px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            border: 1px solid #eadfd2;
            transition: 0.3s;
        }

        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 18px rgba(0,0,0,0.18);
        }

        .category-image {
            width: 100%;
            height: 170px;
            object-fit: cover;
            border-radius: 8px;
        }

        .category-name {
            display: block;
            color: #3b2822;
            font-size: 21px;
            font-weight: bold;
            margin-top: 14px;
        }

        .category-description {
            display: block;
            color: #777;
            font-size: 14px;
            line-height: 1.5;
            margin-top: 8px;
            min-height: 42px;
        }

        @media screen and (max-width: 600px) {
            .heading {
                font-size: 25px;
            }

            .category-image {
                height: 140px;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent"
    runat="server">

    <h1 class="heading">Explore Our Categories</h1>

    <p class="subtitle">
        Discover delicious food for every craving!
    </p>


    <div style="text-align:right; margin:15px 30px;">
    <asp:HyperLink ID="HyperLink1"
        runat="server"
        NavigateUrl="~/UserFeedback.aspx"
        Text="Give Feedback"
        ForeColor="#3B2822"
        Font-Bold="True"
        Font-Size="Large"></asp:HyperLink>
</div>

    <asp:DataList ID="DataList1" runat="server"
        RepeatColumns="4"
        RepeatDirection="Horizontal"
        Width="100%" Height="807px">

        <ItemTemplate>

            <div class="category-card">

                <asp:ImageButton ID="ImageButton1" runat="server"
    ImageUrl='<%# Eval("Category_Image") %>'
    CssClass="category-image"
    CommandName="SelectCategory"
    CommandArgument='<%# Eval("Category_Id") %>'
    CausesValidation="False" OnCommand="ImageButton1_Command1" />

                <asp:Label ID="lblCategoryName" runat="server"
                    Text='<%# Eval("Category_Name") %>'
                    CssClass="category-name">
                </asp:Label>

                <asp:Label ID="lblCategoryDescription" runat="server"
                    Text='<%# Eval("Category_Description") %>'
                    CssClass="category-description">
                </asp:Label>

            </div>

        </ItemTemplate>

    </asp:DataList>

</asp:Content>
