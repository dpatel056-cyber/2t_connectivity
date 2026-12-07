<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="showproducts.aspx.cs" Inherits="_2t_connectivity.users.showproducts" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Products Catalog | All Products</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 15px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-boxes-stacked" style="color: var(--primary-color);"></i> Products Catalog
                    </h1>
                    <asp:LinkButton ID="btnBack" runat="server" OnClick="btnBack_Click" CssClass="btn btn-back">
                        <i class="fa-solid fa-arrow-left"></i> Back
                    </asp:LinkButton>
                </div>

                <div class="text-center">
                    <div class="status-label">
                        <asp:Label ID="Label3" runat="server" Text="Welcome"></asp:Label>
                    </div>
                </div>

                <div class="title-divider"></div>
                <p class="page-subtitle">Explore our collection of available products, view details, and add items to your cart.</p>

                <div class="datalist-container">
                    <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="3" OnItemCommand="DataList1_ItemCommand">
                        <ItemTemplate>
                            <div class="card-item" style="margin: 15px; width: 250px;">
                                <div class="img-box" style="height: 180px;">
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Img") %>' />
                                </div>
                                
                                <div class="card-title" style="margin-top: 10px;">
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                                </div>

                                <div class="card-price">
                                    Rs. <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Price") %>'></asp:Label>
                                </div>

                                <div class="card-actions">
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("Prod_Id") %>' CommandName="cmd_vdlt" CssClass="btn btn-secondary" Style="width: 100%; font-size: 0.85rem; padding: 8px 12px;">
                                        <i class="fa-solid fa-eye"></i> View Details
                                    </asp:LinkButton>
                                    
                                    <asp:LinkButton ID="LinkButton2" runat="server" CommandArgument='<%# Eval("Prod_Id") %>' CommandName="cmd_addcrt" CssClass="btn btn-success" Style="width: 100%; font-size: 0.85rem; padding: 8px 12px;">
                                        <i class="fa-solid fa-cart-plus"></i> Add To Cart
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
