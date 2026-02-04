<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="Assignment5_MrudulaEluri.Member" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
           <h1>Member Page</h1>

    <p>
        This page is for registered members. New users can register below.
        Existing members should log in from the Login page.
    </p>

    <asp:Label ID="lblStatus" runat="server" ForeColor="Red"></asp:Label>
    <hr />

    <h2>Register as New Member</h2>

    <table>
        <tr>
            <td>Username:</td>
            <td><asp:TextBox ID="txtNewUser" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Password:</td>
            <td><asp:TextBox ID="txtNewPass" runat="server" TextMode="Password"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Confirm Password:</td>
            <td><asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Email:</td>
            <td><asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td>Captcha:</td>
            <td>
                Enter the text shown below:<br />
                <asp:Label ID="lblCaptcha" runat="server" Font-Bold="True" />
                <br />
                <asp:TextBox ID="txtCaptcha" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td></td>
            <td>
                <asp:Button ID="btnRegister" runat="server" Text="Register"
                    OnClick="btnRegister_Click" />
            </td>
        </tr>
    </table>

    <hr />

    <h2>Member-Only Area</h2>
    <asp:Label ID="lblWelcome" runat="server"></asp:Label>

    </form>
</body>
</html>
