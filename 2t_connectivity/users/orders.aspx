<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="orders.aspx.cs" Inherits="_2t_connectivity.users.oders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Order Confirmation & Checkout</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card">
                <!-- Header with Navigation -->
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 15px; margin-bottom: 20px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-receipt" style="color: var(--primary-color);"></i> Order Confirmation
                    </h1>
                    <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                        <asp:LinkButton ID="lnkBackCart" runat="server" PostBackUrl="~/users/addtocart.aspx" CssClass="btn btn-secondary">
                            <i class="fa-solid fa-cart-shopping"></i> Back to Cart
                        </asp:LinkButton>
                        <asp:LinkButton ID="lnkDashboard" runat="server" PostBackUrl="~/dashboard.aspx" CssClass="btn btn-back">
                            <i class="fa-solid fa-house"></i> Dashboard
                        </asp:LinkButton>
                    </div>
                </div>

                <!-- User Welcome Badge -->
                <div class="text-center">
                    <div class="status-label">
                        <i class="fa-solid fa-user-check"></i> <asp:Label ID="Label4" runat="server" Text="Welcome User"></asp:Label>
                    </div>
                </div>

                <div class="title-divider"></div>

                <div class="order-section-card">
                    <div class="order-card-header">
                        <i class="fa-solid fa-file-invoice"></i> Order & Personal Details
                    </div>
                    <table class="order-detail-table">
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-hashtag"></i> Order No:</td>
                            <td class="val-col">
                                <span class="order-badge-id">
                                    <asp:Label ID="lblOrderNo" runat="server"></asp:Label>
                                </span>
                            </td>
                            <td class="lbl-col"><i class="fa-regular fa-calendar-days"></i> Order Date:</td>
                            <td class="val-col">
                                <span style="font-weight: 700; color: var(--text-main);">
                                    <asp:Label ID="lblOrderDate" runat="server"></asp:Label>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-user"></i> Customer Name:</td>
                            <td class="val-col" colspan="3">
                                <asp:Label ID="lblCustomerName" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-envelope"></i> Email:</td>
                            <td class="val-col" colspan="3">
                                <asp:Label ID="lblEmail" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-phone"></i> Mobile:</td>
                            <td class="val-col" colspan="3">
                                <asp:Label ID="lblMobile" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-location-dot"></i> Delivery Address:</td>
                            <td class="val-col" colspan="3">
                                <asp:Label ID="lblAddress" runat="server"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </div>

                <div class="order-section-card">
                    <div class="order-card-header">
                        <i class="fa-solid fa-box-open"></i> Product Details
                    </div>
                    <div style="overflow-x: auto;">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="custom-grid cart-table" GridLines="None">
                            <EmptyDataTemplate>
                                <div class="empty-cart-box">
                                    <i class="fa-solid fa-cart-shopping empty-cart-icon"></i>
                                    <h3 class="empty-cart-title">No Products in Current Order</h3>
                                    <p class="empty-cart-desc">Your order cart is currently empty. Explore products and add them to cart.</p>
                                    <a href="showcompany.aspx" class="btn btn-success" style="margin-top: 10px;">
                                        <i class="fa-solid fa-bag-shopping"></i> Start Shopping
                                    </a>
                                </div>
                            </EmptyDataTemplate>
                            <Columns>
                                <%--<asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <div class="cart-img-wrap">
                                            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Img") %>' CssClass="cart-img" AlternateText="Product Image" />
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                <asp:TemplateField HeaderText="Product Name">
                                    <ItemTemplate>
                                        <div class="cart-prod-name">
                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Price">
                                    <ItemTemplate>
                                        <div class="cart-price-tag">
                                            Rs. <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Price") %>'></asp:Label>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Quantity">
                                    <ItemTemplate>
                                        <span class="quantity-badge">
                                            <i class="fa-solid fa-layer-group"></i> <asp:Label ID="Label3" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total">
                                    <ItemTemplate>
                                        <div class="cart-price-tag" style="background: #eef2ff; color: var(--primary-dark); border-color: #c7d2fe;">
                                            Rs. <asp:Label ID="lblItemTotal" runat="server" Text='<%# (Convert.ToDecimal(Eval("Prod_Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("0.00") %>'></asp:Label>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <div class="order-section-card">
                    <div class="order-card-header">
                        <i class="fa-solid fa-credit-card"></i> Payment Details
                    </div>
                    <table class="order-detail-table">
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-list-check"></i> Sub Total:</td>
                            <td class="val-col">
                                <span style="font-size: 1.1rem; font-weight: 700; color: #334155;">
                                    Rs. <asp:Label ID="lblSubTotal" runat="server">0.00</asp:Label>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-truck"></i> Delivery Charge:</td>
                            <td class="val-col">
                                <span style="font-size: 1.05rem; font-weight: 700; color: #047857;">
                                    Rs. <asp:Label ID="lblDeliveryCharge" runat="server">0.00</asp:Label>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-money-bill-wave"></i> Grand Total:</td>
                            <td class="val-col">
                                <span style="font-size: 1.1rem; font-weight: 700; color: #334155;">
                                    Rs. <asp:Label ID="lblGrandTotal" runat="server">0.00</asp:Label>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-wallet"></i> Payment Method:</td>
                            <td class="val-col">
                                <div class="order-payment-radios">
                                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" AutoPostBack="True" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="UPI" Selected="True">UPI</asp:ListItem>
                                        <asp:ListItem Value="COD">COD</asp:ListItem>
                                        <asp:ListItem Value="GPay">GPay</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td class="lbl-col"><i class="fa-solid fa-circle-info"></i> Payment Status:</td>
                            <td class="val-col">
                                <span class="order-badge-status">
                                    <i class="fa-solid fa-clock"></i> <asp:Label ID="lblPaymentStatus" runat="server">Pending</asp:Label>
                                </span>
                            </td>
                        </tr>
                    </table>
                </div>

                <div class="text-center" style="margin: 35px 0 20px 0;">
                    <asp:Button ID="Button1" runat="server" Text="Place Order" OnClick="Button1_Click" CssClass="btn btn-checkout" Style="padding: 15px 55px; font-size: 1.15rem; min-width: 250px;" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
