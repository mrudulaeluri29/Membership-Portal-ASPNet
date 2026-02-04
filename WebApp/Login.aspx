<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Assignment5_MrudulaEluri.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login – Assignment 6 Portal</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Login</h1>

        <p>
            Use this page to log in as either a <strong>Member</strong> or
            <strong>Staff</strong>. Staff accounts are stored in
            <code>Staff.xml</code>, and member accounts are stored in
            <code>Member.xml</code> with SHA-256 hashed passwords.
        </p>

        <table>
            <tr>
                <td>Username:</td>
                <td>
                    <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Password:</td>
                <td>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Role:</td>
                <td>
                    <asp:RadioButtonList ID="rblRole" runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem Text="Member" Value="Member" Selected="True" />
                        <asp:ListItem Text="Staff" Value="Staff" />
                    </asp:RadioButtonList>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnLogin" runat="server"
                        Text="Log In"
                        OnClick="btnLogin_Click" />
                </td>
            </tr>
        </table>

        <br />
        <asp:Label ID="lblLoginMessage" runat="server" ForeColor="Red"></asp:Label>

    </form>
</body>
</html>
