<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="showcompany.aspx.cs" Inherits="_2t_connectivity.showcompany" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Companies</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 30px;">
            <div class="main-card">
                <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 15px;">
                    <h1 class="page-title" style="margin-bottom: 0;">
                        <i class="fa-solid fa-city" style="color: var(--primary-color);"></i> Partner Companies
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
                <p class="page-subtitle">Select a company below to explore its available products</p>

                <div class="datalist-container">
                    <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="3" OnItemCommand="DataList1_ItemCommand">
                        <ItemTemplate>
                            <div class="card-item" style="margin: 15px; width: 220px;">
                                <div class="img-box">
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Comp_Cover_Img") %>' />
                                </div>
                                <div class="card-title">
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("Comp_Id") %>' CommandName="cmd_cmid" Text='<%# Eval("Comp_Name") %>' Style="font-size: 1.1rem; font-weight: 600; color: var(--primary-color);">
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
