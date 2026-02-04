<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TryIt.aspx.cs" Inherits="Assignment5_MrudulaEluri.TryIt" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TryIt Page - Mrudula Eluri</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>TryIt Page</h1>

        <h2>1. Test Global.asax</h2>
        <asp:Label ID="lblAppStart" runat="server" Text=""></asp:Label><br />
        <asp:Label ID="lblSessionStart" runat="server" Text=""></asp:Label>
        <hr />

        <h2>2. Test Hashing DLL</h2>
        Enter text: <asp:TextBox ID="txtHashInput" runat="server"></asp:TextBox>
        <asp:Button ID="btnHash" runat="server" Text="Compute Hash" OnClick="btnHash_Click" />
        <br /><br />
        <asp:Label ID="lblHashOutput" runat="server" Text=""></asp:Label>
        <hr />

        <h2>3. Test Web Service (HelloService)</h2>
        Enter name: <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
        <asp:Button ID="btnCallService" runat="server" Text="Call Service" OnClick="btnCallService_Click" />
        <br /><br />
        <asp:Label ID="lblServiceResult" runat="server" Text=""></asp:Label>
    </form>
</body>
</html>
