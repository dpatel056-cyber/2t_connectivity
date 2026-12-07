<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="_2t_connectivity.login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login | Enterprise Store Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="~/css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-container" style="padding-top: 50px;">
            <div class="main-card narrow text-center">
                <h1 class="page-title">
                    <i class="fa-solid fa-right-to-bracket" style="color: var(--primary-color);"></i> Account Login
                </h1>
                <p class="page-subtitle">Welcome back! Please enter your credentials to log in.</p>
                <div class="title-divider"></div>

                <table class="form-table" style="margin: 0 auto;">
                    <tr>
                        <td><i class="fa-solid fa-user"></i> Username:</td>
                        <td>
                            <asp:TextBox ID="TextBox1" runat="server" Placeholder="admin@gmail.com or customer email"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><i class="fa-solid fa-key"></i> Password:</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" Placeholder="Enter your password"></asp:TextBox>
                        </td>
                    </tr>
                </table>

                <div class="mt-20">
                    <asp:Button ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" CssClass="btn" Style="width: 100%; max-width: 320px;" />
                </div>

                <div style="margin-top: 20px; padding: 14px 18px; background: linear-gradient(135deg, #eff6ff 0%, #eef2ff 100%); border: 1.5px solid #bfdbfe; border-radius: 12px; font-size: 0.88rem; text-align: left; max-width: 340px; margin-left: auto; margin-right: auto; box-shadow: 0 4px 12px rgba(59, 130, 246, 0.08);">
                    <div style="font-weight: 800; margin-bottom: 8px; display: flex; align-items: center; gap: 8px; color: #1e40af; font-size: 0.92rem;">
                        <i class="fa-solid fa-shield-halved" style="color: #2563eb; font-size: 1.05rem;"></i> Admin Access Credentials:
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px; color: #475569;">
                        <span style="font-weight: 600;">Email:</span>
                        <code style="background: #ffffff; padding: 3px 10px; border-radius: 6px; font-weight: 700; color: #1d4ed8; border: 1px solid #dbeafe; font-family: monospace;">admin@gmail.com</code>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; color: #475569;">
                        <span style="font-weight: 600;">Password:</span>
                        <code style="background: #ffffff; padding: 3px 10px; border-radius: 6px; font-weight: 700; color: #1d4ed8; border: 1px solid #dbeafe; font-family: monospace;">admin123</code>
                    </div>
                </div>

                <div class="mt-20" style="font-size: 0.9rem; color: #6b7280;">
                    Don't have an account? 
                    <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/register.aspx" Style="font-weight: 600;">
                        <i class="fa-solid fa-user-plus"></i> Register Now
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
