<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewDetails.aspx.cs" Inherits="_2t_connectivity.users.viewDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card medium">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 15px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-circle-info" style="color: var(--primary-color);"></i> Product Specification
                    </h1>
                    <asp:LinkButton ID="btnBack" runat="server" OnClick="btnBack_Click" CssClass="btn btn-back">
                        <i class="fa-solid fa-arrow-left"></i> Back
                    </asp:LinkButton>
                </div>

                <div class="text-center">
                    <div class="status-label">
                        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>

                <div class="title-divider"></div>

                <asp:DataList ID="DataList1" runat="server" Style="width: 100%;">
                    <ItemTemplate>
                        <div class="product-detail-card">
                            <div class="detail-img-container" style="width: 100%; height: 260px; display: flex; align-items: center; justify-content: center; background: #ffffff; border-radius: var(--radius-md); padding: 10px; border: 1px solid var(--border-color); box-shadow: var(--shadow-sm); overflow: hidden; margin-bottom: 20px;">
                                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Img") %>' Style="max-width: 100%; max-height: 100%; object-fit: contain; border-radius: var(--radius-sm);" />
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-tag"></i> Name:</span>
                                <span class="detail-value">
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                                </span>
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-money-bill-wave"></i> Price:</span>
                                <span class="detail-value" style="color: #047857; font-weight: 700; font-size: 1.1rem;">
                                    Rs. <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Price") %>'></asp:Label>
                                </span>
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-barcode"></i> Model:</span>
                                <span class="detail-value">
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("Prod_Model") %>'></asp:Label>
                                </span>
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-align-left"></i> Description:</span>
                                <span class="detail-value">
                                    <asp:Label ID="Label5" runat="server" Text='<%# Eval("Prod_Desc") %>'></asp:Label>
                                </span>
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-weight-hanging"></i> Weight:</span>
                                <span class="detail-value">
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("Prod_Weight") %>'></asp:Label>
                                </span>
                            </div>

                            <div class="detail-row">
                                <span class="detail-label"><i class="fa-solid fa-sliders"></i> Configuration:</span>
                                <span class="detail-value">
                                    <asp:Label ID="Label7" runat="server" Text='<%# Eval("Prod_Config") %>'></asp:Label>
                                </span>
                            </div>

                            <div style="margin-top: 25px; text-align: center;">
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument="cmd_addcrt" CssClass="btn btn-success" Style="width: 100%; padding: 12px;">
                                    <i class="fa-solid fa-cart-plus"></i> Add To Cart
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </div>
        </div>
    </form>
</body>
</html>
