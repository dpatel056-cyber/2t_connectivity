<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="admin_dashboard.aspx.cs" Inherits="_2t_connectivity.users.admin_dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard | Enterprise Management Portal</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <!-- Relative & Root Stylesheet Links -->
    <link href="../css/style.css" rel="stylesheet" type="text/css" />
    <link href="../css/admin_dashboard.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-layout">
            <!-- ================= LEFT SIDEBAR ================= -->
            <aside class="admin-sidebar">
                <!-- Brand / Logo Header -->
                <div class="sidebar-brand">
                    <div class="brand-icon-box">
                        <i class="fa-solid fa-shield-halved"></i>
                    </div>
                    <div>
                        <div class="brand-title">AdminCenter</div>
                        <div class="brand-subtitle">Store Management</div>
                    </div>
                </div>

                <!-- Navigation Links -->
                <nav class="sidebar-nav">
                    <div class="nav-category">Main Menu</div>
                    <a href="admin_dashboard.aspx" class="nav-link-item active">
                        <i class="fa-solid fa-gauge-high"></i> Dashboard
                    </a>

                    <div class="nav-category">Management Modules</div>
                    <a href="Add_Company.aspx" class="nav-link-item">
                        <i class="fa-solid fa-circle-plus"></i> Add Company
                    </a>
                    <a href="Add_Products.aspx" class="nav-link-item">
                        <i class="fa-solid fa-cart-plus"></i> Add Product
                    </a>
                    <a href="Manage_Order.aspx" class="nav-link-item">
                        <i class="fa-solid fa-clipboard-list"></i> Manage Orders
                    </a>
                </nav>

                <!-- Sidebar Footer with Logout -->
                <div class="sidebar-footer">
                    <asp:LinkButton ID="btnSidebarLogout" runat="server" OnClick="btnLogout_Click" CssClass="btn-sidebar-logout">
                        <i class="fa-solid fa-arrow-right-from-bracket"></i> Sign Out
                    </asp:LinkButton>
                </div>
            </aside>

            <!-- ================= MAIN CONTENT AREA ================= -->
            <main class="admin-main">
                <!-- Welcome Hero Banner -->
                <div class="welcome-hero">
                    <div class="welcome-text">
                        <h2>Welcome back, <asp:Label ID="lblWelcomeAdmin" runat="server" Text="Admin"></asp:Label>! <i class="fa-solid fa-hand fa-shake" style="color: #fbbf24; font-size: 1.3rem;"></i></h2>
                        <p>Here is what's happening with your partner companies, products, orders, and sales activity today.</p>
                    </div>
                    <div class="welcome-pills">
                        <a href="Add_Company.aspx" class="quick-pill">
                            <i class="fa-solid fa-plus"></i> New Company
                        </a>
                        <a href="Add_Products.aspx" class="quick-pill">
                            <i class="fa-solid fa-plus"></i> New Product
                        </a>
                        <a href="Manage_Order.aspx" class="quick-pill">
                            <i class="fa-solid fa-list-check"></i> Manage Orders
                        </a>
                    </div>
                </div>

                <!-- KPI Metrics Summary Grid (4 Cards per Row) -->
                <div class="kpi-grid">
                    <!-- 1. Total Companies -->
                    <div class="kpi-card purple">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Total Companies</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblTotalCompanies" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box purple">
                                <i class="fa-solid fa-building"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Total Products -->
                    <div class="kpi-card emerald">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Total Products</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box emerald">
                                <i class="fa-solid fa-boxes-stacked"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 3. Total Customers -->
                    <div class="kpi-card cyan">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Total Customers</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box cyan">
                                <i class="fa-solid fa-users"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 4. Total Revenue -->
                    <div class="kpi-card rose">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Total Revenue</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblTotalRevenue" runat="server" Text="0.00"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box rose">
                                <i class="fa-solid fa-wallet"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 5. Total Orders -->
                    <div class="kpi-card blue">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Total Orders</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box blue">
                                <i class="fa-solid fa-cart-shopping"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 6. Total Pending Orders -->
                    <div class="kpi-card amber">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Pending Orders</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblPendingOrders" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box amber">
                                <i class="fa-solid fa-clock"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 7. Completed Orders -->
                    <div class="kpi-card green">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Completed Orders</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblCompletedOrders" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box green">
                                <i class="fa-solid fa-circle-check"></i>
                            </div>
                        </div>
                    </div>

                    <!-- 8. Cancelled Orders -->
                    <div class="kpi-card red">
                        <div class="kpi-top">
                            <div>
                                <div class="kpi-title">Cancel Orders</div>
                                <div class="kpi-value">
                                    <asp:Label ID="lblCancelledOrders" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="kpi-icon-box red">
                                <i class="fa-solid fa-circle-xmark"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Quick Administrative Operations Grid -->
                <div class="section-card">
                    <div class="section-header">
                        <div class="section-title">
                            <i class="fa-solid fa-bolt"></i> Quick Operations & Module Access
                        </div>
                        <span style="font-size: 0.85rem; color: var(--text-muted); font-weight: 500;">
                            Instant access to management modules
                        </span>
                    </div>

                    <div class="action-tiles-grid">
                        <!-- Add Company -->
                        <a href="Add_Company.aspx" class="action-tile">
                            <div class="tile-icon" style="background: linear-gradient(135deg, #6366f1 0%, #4338ca 100%);">
                                <i class="fa-solid fa-building-flag"></i>
                            </div>
                            <div class="tile-content">
                                <div class="tile-title">
                                    Add Company <i class="fa-solid fa-angle-right" style="font-size: 0.8rem; color: #94a3b8;"></i>
                                </div>
                                <div class="tile-desc">
                                    Register partner companies, owners, official emails, addresses, and cover images.
                                </div>
                            </div>
                        </a>

                        <!-- Add Products -->
                        <a href="Add_Products.aspx" class="action-tile">
                            <div class="tile-icon" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">
                                <i class="fa-solid fa-box-open"></i>
                            </div>
                            <div class="tile-content">
                                <div class="tile-title">
                                    Add Products <i class="fa-solid fa-angle-right" style="font-size: 0.8rem; color: #94a3b8;"></i>
                                </div>
                                <div class="tile-desc">
                                    Upload new inventory catalog with model, weight, pricing, and product images.
                                </div>
                            </div>
                        </a>

                        <!-- Manage Orders -->
                        <a href="Manage_Order.aspx" class="action-tile">
                            <div class="tile-icon" style="background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);">
                                <i class="fa-solid fa-clipboard-check"></i>
                            </div>
                            <div class="tile-content">
                                <div class="tile-title">
                                    Manage Orders <i class="fa-solid fa-angle-right" style="font-size: 0.8rem; color: #94a3b8;"></i>
                                </div>
                                <div class="tile-desc">
                                    Review customer purchase orders, update payment status and delivery flow.
                                </div>
                            </div>
                        </a>

                        
                    </div>
                </div>

                <!-- Recent Customer Orders Section (Full Width) -->
                <div class="section-card">
                    <div class="section-header">
                        <div class="section-title">
                            <i class="fa-solid fa-clock-rotate-left"></i> Recent Customer Orders
                        </div>
                        <a href="Manage_Order.aspx" style="font-size: 0.86rem; font-weight: 700; color: var(--primary); text-decoration: none;">
                            View All Orders <i class="fa-solid fa-arrow-right"></i>
                        </a>
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="gvRecentOrders" runat="server" AutoGenerateColumns="False" CssClass="admin-table" GridLines="None" Width="100%">
                            <EmptyDataTemplate>
                                <div class="empty-box">
                                    <i class="fa-solid fa-inbox"></i>
                                    <div style="font-weight: 700; font-size: 1rem; color: var(--text-dark); margin-bottom: 4px;">No Orders Found</div>
                                    <p style="font-size: 0.85rem;">New customer orders will automatically appear here.</p>
                                </div>
                            </EmptyDataTemplate>
                            <Columns>
                                <asp:TemplateField HeaderText="Order #">
                                    <ItemTemplate>
                                        <span style="font-family: monospace; font-weight: 800; color: var(--primary); background: #eef2ff; padding: 3px 8px; border-radius: 6px;">
                                            <%# Eval("Order_Id") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Customer">
                                    <ItemTemplate>
                                        <div style="font-weight: 700; color: var(--text-dark);">
                                            <i class="fa-regular fa-user" style="color: #94a3b8; margin-right: 6px;"></i>
                                            <%# Eval("CustomerName") %>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount">
                                    <ItemTemplate>
                                        <span style="font-weight: 800; color: #047857;">
                                            <i class="fa-solid fa-indian-rupee-sign" style="font-size: 0.82rem; margin-right: 2px;"></i><%# Eval("Order_Payment_Amount") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Payment">
                                    <ItemTemplate>
                                        <span class='pill-badge pill-<%# Eval("Order_Payment_Status").ToString().ToLower() %>'>
                                            <%# Eval("Order_Payment_Status") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='pill-badge pill-<%# (Eval("Order_Status") != null && !string.IsNullOrEmpty(Eval("Order_Status").ToString())) ? Eval("Order_Status").ToString().ToLower() : "pending" %>'>
                                            <%# (Eval("Order_Status") != null && !string.IsNullOrEmpty(Eval("Order_Status").ToString())) ? Eval("Order_Status") : "Pending" %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>