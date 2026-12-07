<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="_2t_connectivity.register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container">
            <!-- Registration Form Card -->
            <div class="main-card medium">
                <h1 class="page-title">
                    <i class="fa-solid fa-user-plus" style="color: var(--primary-color);"></i> User Registration
                </h1>
                <p class="page-subtitle">Create your account or manage registered users</p>
                <div class="title-divider"></div>

                <table class="form-table">
                    <tr>
                        <td><i class="fa-solid fa-user"></i> Full Name:</td>
                        <td>
                            <asp:TextBox ID="TextBox1" runat="server" Placeholder="Enter your name"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-venus-mars"></i> Gender:</td>
                        <td>
                            <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal" CssClass="radio-list">
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-envelope"></i> Email Address:</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server" TextMode="Email" Placeholder="example@email.com"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-lock"></i> Password:</td>
                        <td>
                            <asp:TextBox ID="TextBox5" runat="server" TextMode="Password" Placeholder="Enter password"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-city"></i> City:</td>
                        <td>
                            <asp:DropDownList ID="DropDownList1" runat="server">
                                <asp:ListItem>--Selected City--</asp:ListItem>
                                <asp:ListItem>Rajkot</asp:ListItem>
                                <asp:ListItem>Surat</asp:ListItem>
                                <asp:ListItem>Ahemdabad</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-location-dot"></i> Address:</td>
                        <td>
                            <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine" Rows="2" Placeholder="Enter full address"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-phone"></i> Mobile Number:</td>
                        <td>
                            <asp:TextBox ID="TextBox4" runat="server" Placeholder="Enter mobile number"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-image"></i> Profile Image:</td>
                        <td>
                            <asp:FileUpload ID="FileUpload1" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td></td>
                        <td style="padding-top: 15px;">
                            <asp:Button ID="Button1" runat="server" Text="Save" OnClick="Button1_Click" CssClass="btn" />
                            <div style="margin-top: 15px; font-size: 0.9rem; color: #6b7280;">
                                Already have an account? 
                                <asp:LinkButton ID="LinkButton3" runat="server" PostBackUrl="~/login.aspx" style="font-weight: 600;">
                                    <i class="fa-solid fa-right-to-bracket"></i> Login Here
                                </asp:LinkButton>
                            </div>
                        </td>
                    </tr>
                </table>
            </div>

            <!-- Users Grid Card -->
            <div class="main-card">
                <h2 class="page-title" style="font-size: 1.4rem;">
                    <i class="fa-solid fa-users" style="color: var(--primary-color);"></i> Registered Users
                </h2>
                <div class="title-divider"></div>

                <div style="overflow-x: auto;">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand1" CssClass="custom-grid">
                        <Columns>
                            <asp:TemplateField HeaderText="ID">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Name">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Name") %>' Font-Bold="true"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Gender">
                                <ItemTemplate>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Gender") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Email">
                                <ItemTemplate>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("Email") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="City">
                                <ItemTemplate>
                                    <asp:Label ID="Label5" runat="server" Text='<%# Eval("City") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Address">
                                <ItemTemplate>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("Address") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mobile">
                                <ItemTemplate>
                                    <asp:Label ID="Label7" runat="server" Text='<%# Eval("Mobile") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" Height="60" Width="60" ImageUrl='<%# Eval("Image") %>' Style="border-radius: 50%; object-fit: cover;" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Edit">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edt" CssClass="action-link">
                                        <i class="fa-solid fa-pen-to-square"></i> Edit
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Delete">
                                <ItemTemplate>
                                    <asp:LinkButton ID="LinkButton2" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_dlt" CssClass="action-link delete">
                                        <i class="fa-solid fa-trash"></i> Delete
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
