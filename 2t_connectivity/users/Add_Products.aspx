<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Products.aspx.cs" Inherits="_2t_connectivity.users.Add_Products" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Product</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card medium">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 15px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-box-open" style="color: var(--primary-color);"></i> Add New Product
                    </h1>
                    <asp:LinkButton ID="btnBack" runat="server" OnClick="btnBack_Click" CssClass="btn btn-back">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </asp:LinkButton>
                </div>

                <div class="text-center">
                    <div class="status-label">
                        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>

                <div class="title-divider"></div>

                <table class="form-table">
                    <tr>
                        <td><i class="fa-solid fa-building"></i> Select Company:</td>
                        <td>
                            <asp:DropDownList ID="drpcid" runat="server" AutoPostBack="True">
                                <asp:ListItem>--Select Company--</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-tag"></i> Product Name:</td>
                        <td>
                            <asp:TextBox ID="pnm" runat="server" Placeholder="Enter product title"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-barcode"></i> Product Model:</td>
                        <td>
                            <asp:TextBox ID="pmdl" runat="server" Placeholder="Model / SKU number"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-align-left"></i> Description:</td>
                        <td>
                            <asp:TextBox ID="pdecs" runat="server" TextMode="MultiLine" Rows="2" Placeholder="Short product description"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-weight-hanging"></i> Weight:</td>
                        <td>
                            <asp:TextBox ID="twgt" runat="server" Placeholder="e.g. 500g, 1.2kg"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-indian-rupee-sign"></i> Price:</td>
                        <td>
                            <asp:TextBox ID="txtprc" runat="server" Placeholder="Enter price (e.g. 500)"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-sliders"></i> Configuration:</td>
                        <td>
                            <asp:TextBox ID="pconfi" runat="server" Placeholder="Product specs / features"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-image"></i> Product Image:</td>
                        <td>
                            <asp:FileUpload ID="fimg" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td style="padding-top: 15px;">
                            <asp:Button ID="Button1" runat="server" Text="Save Product" OnClick="Button1_Click" CssClass="btn btn-success" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </form>
</body>
</html>
