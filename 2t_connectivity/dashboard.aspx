<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="_2t_connectivity.dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Portal | Store Home</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css?v=2" rel="stylesheet" type="text/css" runat="server" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card medium text-center">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; flex-wrap: wrap; gap: 10px;">
                    <div>
                        <h1 class="page-title" style="margin-bottom: 0; justify-content: flex-start;">
                            <i class="fa-solid fa-store" style="color: var(--primary-color);"></i> Customer Portal
                        </h1>
                    </div>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <asp:Button ID="btnlogout" runat="server" Text="Logout" OnClick="btnlogout_Click" CssClass="btn btn-secondary" />
                    </div>
                </div>

                <div class="status-label">
                    <i class="fa-solid fa-circle-user"></i> <asp:Label ID="Label1" runat="server" Text="Welcome User"></asp:Label>
                </div>

                <div class="title-divider"></div>

                <p class="page-subtitle">Browse partner companies and products, manage your shopping cart, and track orders.</p>

                <div class="dashboard-grid">
                    <!-- 1. Show Companies -->
                    <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/users/showcompany.aspx" CssClass="dashboard-card">
                        <div class="dashboard-icon" style="background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%);">
                            <i class="fa-solid fa-city"></i>
                        </div>
                        <span style="font-size: 1.05rem; font-weight: 700;">Show Companies</span>
                        <small style="color: #64748b; font-size: 0.8rem; margin-top: 4px; display: block;">Browse partner brands</small>
                    </asp:LinkButton>

                    <!-- 2. Show Products -->
                    <asp:LinkButton ID="LinkButton2" runat="server" PostBackUrl="~/users/showproducts.aspx" CssClass="dashboard-card">
                        <div class="dashboard-icon" style="background: linear-gradient(135deg, #6366f1 0%, #4f46e5 100%);">
                            <i class="fa-solid fa-boxes-stacked"></i>
                        </div>
                        <span style="font-size: 1.05rem; font-weight: 700;">Show Products</span>
                        <small style="color: #64748b; font-size: 0.8rem; margin-top: 4px; display: block;">Browse all products</small>
                    </asp:LinkButton>

                    <!-- 3. View Cart -->
                    <asp:LinkButton ID="LinkButton3" runat="server" PostBackUrl="~/users/addtocart.aspx" CssClass="dashboard-card">
                        <div class="dashboard-icon" style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);">
                            <i class="fa-solid fa-cart-shopping"></i>
                        </div>
                        <span style="font-size: 1.05rem; font-weight: 700;">Shopping Cart</span>
                        <small style="color: #64748b; font-size: 0.8rem; margin-top: 4px; display: block;">Review items & checkout</small>
                    </asp:LinkButton>

                    <!-- 4. My Orders -->
                    <asp:LinkButton ID="LinkButton4" runat="server" PostBackUrl="~/users/orders.aspx" CssClass="dashboard-card">
                        <div class="dashboard-icon" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                            <i class="fa-solid fa-receipt"></i>
                        </div>
                        <span style="font-size: 1.05rem; font-weight: 700;">My Orders</span>
                        <small style="color: #64748b; font-size: 0.8rem; margin-top: 4px; display: block;">Track purchases & status</small>
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
