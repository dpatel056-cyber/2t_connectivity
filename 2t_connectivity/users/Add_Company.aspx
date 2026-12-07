<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Company.aspx.cs" Inherits="_2t_connectivity.users.Add_Company" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Company</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card medium">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 15px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-building" style="color: var(--primary-color);"></i> Add Company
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
                        <td><i class="fa-solid fa-building-user"></i> Company Name:</td>
                        <td>
                            <asp:TextBox ID="txtnm" runat="server" Placeholder="Enter company name"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-user-tie"></i> Owner Name:</td>
                        <td>
                            <asp:TextBox ID="txtonm" runat="server" Placeholder="Enter owner name"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-envelope"></i> Email Address:</td>
                        <td>
                            <asp:TextBox ID="txteml" runat="server" TextMode="Email" Placeholder="company@domain.com"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-location-dot"></i> Address:</td>
                        <td>
                            <asp:TextBox ID="txtadd" runat="server" TextMode="MultiLine" Rows="2" Placeholder="Company physical address"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-image"></i> Cover Image:</td>
                        <td>
                            <asp:FileUpload ID="fimg" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td style="padding-top: 15px;">
                            <asp:Button ID="Button1" runat="server" Text="Add Company" OnClick="Button1_Click" CssClass="btn btn-success" />
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </form>
</body>
</html>
