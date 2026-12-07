<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addtocart.aspx.cs" Inherits="_2t_connectivity.users.addtocart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Shopping Cart</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 15px; margin-bottom: 20px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-cart-shopping" style="color: var(--primary-color);"></i> My Shopping Cart
                    </h1>
                    <asp:LinkButton ID="lnkBack" runat="server" PostBackUrl="~/dashboard.aspx" CssClass="btn btn-back">
                        <i class="fa-solid fa-house"></i> Dashboard
                    </asp:LinkButton>
                </div>

                <div class="text-center">
                    <div class="status-label">
                        <i class="fa-solid fa-user-check"></i> <asp:Label ID="Label1" runat="server" Text="Welcome User"></asp:Label>
                    </div>
                </div>

                <div class="title-divider"></div>

                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Prod_Id" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit" CssClass="custom-grid cart-table" OnRowUpdating="GridView1_RowUpdating" OnRowCommand="GridView1_RowCommand" GridLines="None">
                        <EmptyDataTemplate>
                            <div class="empty-cart-box">
                                <i class="fa-solid fa-cart-shopping empty-cart-icon"></i>
                                <h3 class="empty-cart-title">Your Cart is Currently Empty</h3>
                                <p class="empty-cart-desc">Looks like you haven't added any items to your cart yet.</p>
                                <a href="showcompany.aspx" class="btn btn-success" style="margin-top: 10px;">
                                    <i class="fa-solid fa-bag-shopping"></i> Start Shopping
                                </a>
                            </div>
                        </EmptyDataTemplate>
                        <Columns>
                            <asp:TemplateField HeaderText="Product Image">
                                <ItemTemplate>
                                    <div class="cart-img-wrap">
                                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Img") %>' CssClass="cart-img" AlternateText="Product" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <div class="cart-prod-name">
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Unit Price">
                                <ItemTemplate>
                                    <div class="cart-price-tag">
                                        <i class="fa-solid fa-indian-rupee-sign"></i> <asp:Label ID="Label3" runat="server" Text='<%# Eval("Prod_Price") %>'></asp:Label>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Quantity">
                                <EditItemTemplate>
                                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control qty-select">
                                        <asp:ListItem>1</asp:ListItem>
                                        <asp:ListItem>2</asp:ListItem>
                                        <asp:ListItem>3</asp:ListItem>
                                        <asp:ListItem>4</asp:ListItem>
                                        <asp:ListItem>5</asp:ListItem>
                                        <asp:ListItem>6</asp:ListItem>
                                        <asp:ListItem>7</asp:ListItem>
                                        <asp:ListItem>8</asp:ListItem>
                                        <asp:ListItem>9</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                    </asp:DropDownList>
                                </EditItemTemplate>
                                <ItemTemplate>
                                    <span class="quantity-badge">
                                        <i class="fa-solid fa-layer-group"></i> <asp:Label ID="Label4" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField HeaderText="Modify Qty" ShowEditButton="True" ButtonType="Link" EditText="&lt;i class='fa-solid fa-pen-to-square'&gt;&lt;/i&gt; Edit Qty" UpdateText="&lt;i class='fa-solid fa-check'&gt;&lt;/i&gt; Update" CancelText="&lt;i class='fa-solid fa-xmark'&gt;&lt;/i&gt; Cancel" ControlStyle-CssClass="action-link edit-btn" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton1" runat="server" CssClass="action-link delete-btn" CommandName="rmv" CommandArgument='<%# Eval("Cart_Id") %>'>
                                        <i class="fa-solid fa-trash"></i> Remove
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Cart Summary & Checkout Footer -->
                <div class="cart-footer-card">
                    <div class="cart-total-wrapper">
                        <span class="total-heading">
                            <i class="fa-solid fa-receipt"></i> Order Summary:
                        </span>
                        <div class="total-badge">
                            Total : <i class="fa-solid fa-indian-rupee-sign"></i> <asp:Label ID="Label5" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                    <div class="cart-checkout-wrapper">
                        <asp:Button ID="Button1" runat="server" Text="Proceed To Checkout" OnClick="Button1_Click" CssClass="btn btn-checkout" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
