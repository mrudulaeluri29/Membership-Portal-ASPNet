<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="Assignment5_MrudulaEluri.Staff" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <!-- Title and explanation -->
        <h1>Staff Page (Admin Only)</h1>
        <p>
            This page is restricted to staff accounts. Only users who log in as staff
            (for example, TA) should be able to see the content below.
        </p>

        <!-- Staff status / welcome message -->
        <asp:Label ID="lblStaffStatus" runat="server" ForeColor="Blue"></asp:Label>
        <hr />

        <!-- Section: Registered Members (staff view only) -->
        <h2>Registered Members</h2>
        <p>
            Staff can view a list of registered members, which is loaded from Member.xml.
        </p>
        <!-- Later we will load Member.xml and bind it to this control -->
        <asp:GridView ID="gvMembers" runat="server" AutoGenerateColumns="true"></asp:GridView>

        <hr />

        <!-- Optional Section: Add New Staff Account -->
        <h2>Add New Staff Account</h2>
        <p>
            Use this section to create additional staff users. The password will be
            hashed and stored in Staff.xml (implemented later).
        </p>

        <table>
            <tr>
                <td>Username:</td>
                <td><asp:TextBox ID="txtNewStaffUser" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Password:</td>
                <td><asp:TextBox ID="txtNewStaffPass" runat="server" TextMode="Password"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Role:</td>
                <td>
                    <asp:DropDownList ID="ddlNewStaffRole" runat="server">
                        <asp:ListItem Text="Staff" Value="Staff" Selected="True" />
                        <asp:ListItem Text="Admin" Value="Admin" />
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnAddStaff" runat="server" Text="Add Staff"
                        OnClick="btnAddStaff_Click" />
                </td>
            </tr>
        </table>

        <asp:Label ID="lblAddStaffStatus" runat="server" ForeColor="Red"></asp:Label>
    </div>
</form>

</body>
</html>
