<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Manage_Order.aspx.cs" Inherits="_2t_connectivity.users.Manage_Order" %>

<%@ Register assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Orders</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css?v=2" rel="stylesheet" type="text/css" runat="server" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card">
                <div class="manage-orders-header">
                    <div>
                        <h1 class="page-title" style="justify-content: flex-start; margin-bottom: 4px;">
                            <i class="fa-solid fa-clipboard-list" style="color: var(--primary-color);"></i> Manage Orders
                        </h1>
                        <p class="manage-orders-subtitle">Review customer orders and payment details.</p>
                    </div>
                    <div class="manage-orders-actions">
                        <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" CssClass="btn btn-report" OnClick="btnGenerateReport_Click" />
                        <a class="btn btn-secondary manage-orders-back" href="admin_dashboard.aspx">
                            <i class="fa-solid fa-arrow-left"></i> Dashboard
                        </a>
                    </div>
                </div>
                <div class="title-divider manage-orders-divider"></div>
                <div class="manage-orders-table-wrap">
                    <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Order_Id" CssClass="custom-grid manage-orders-grid" GridLines="None" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowUpdating="GridView1_RowUpdating" >
                    <Columns>
                        <asp:TemplateField HeaderText="Order Id">
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("Order_Id") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="User Id">
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Name">
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Order Date">
                            <ItemTemplate>
                                <asp:Label ID="Label5" runat="server" Text='<%# Eval("Order_Date") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Total Amount">
                            <ItemTemplate>
                                <asp:Label ID="Label6" runat="server" Text='<%# Eval("Order_Payment_Amount") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Payment Method">
                            <ItemTemplate>
                                <asp:Label ID="Label7" runat="server" Text='<%# Eval("Order_Payment_Method") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Payment Status">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlPaymentStatus" runat="server" CssClass="form-control payment-status-select" SelectedValue='<%# Eval("Order_Payment_Status").ToString().ToLower() %>'>
                                    <asp:ListItem Value="pending">Pending</asp:ListItem>
                                    <asp:ListItem Value="paid">Paid</asp:ListItem>
                                    <asp:ListItem Value="failed">Failed</asp:ListItem>
                                    <asp:ListItem Value="refunded">Refunded</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <span class="payment-status-badge"><asp:Label ID="Label8" runat="server" Text='<%# Eval("Order_Payment_Status") %>'></asp:Label></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Order Status">
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlOrderStatus" runat="server" CssClass="form-control payment-status-select" SelectedValue='<%# Eval("Order_Status").ToString().ToLower() %>'>
                                    <asp:ListItem Value="pending">Pending</asp:ListItem>
                                    <asp:ListItem Value="confirmed">Confirmed</asp:ListItem>
                                    <asp:ListItem Value="processing">Processing</asp:ListItem>
                                    <asp:ListItem Value="shipped">Shipped</asp:ListItem>
                                    <asp:ListItem Value="delivered">Delivered</asp:ListItem>
                                    <asp:ListItem Value="cancelled">Cancelled</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <span class="payment-status-badge order-status-badge"><asp:Label ID="lblOrderStatus" runat="server" Text='<%# Eval("Order_Status") %>'></asp:Label></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:CommandField HeaderText="Action" ShowEditButton="True" ButtonType="Link" EditText="&lt;i class='fa-solid fa-pen-to-square'&gt;&lt;/i&gt; Edit" UpdateText="&lt;i class='fa-solid fa-check'&gt;&lt;/i&gt; Update" CancelText="&lt;i class='fa-solid fa-xmark'&gt;&lt;/i&gt; Cancel" ControlStyle-CssClass="action-link edit-btn" />
                    </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
