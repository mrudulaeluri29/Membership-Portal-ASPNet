<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Assignment5_MrudulaEluri.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Assignment 6 – Membership & Staff Portal</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Assignment 6 – Membership & Staff Portal (Mrudula Eluri Team)</h1>

        <!-- Login status -->
        <p>
            <strong>Status:</strong>
            <asp:Label ID="lblStatus" runat="server" ForeColor="Green"></asp:Label>
        </p>

        <!-- Overview -->
        <h2>Application Overview</h2>
        <p>
            This web application extends Assignment 5 into a small membership portal. It includes:
        </p>
        <ul>
            <li>
                <strong>Member Functionality</strong> – users can register and log in
                on <em>Member.aspx</em>. User data is stored in
                <code>App_Data/Member.xml</code> and passwords are hashed using our
                local DLL (HashUtility in the TeamHashingDLL project).
            </li>
            <li>
                <strong>Staff Functionality</strong> – staff users (for example the TA)
                can log in and use <em>Staff.aspx</em> to view registered members and
                add new staff accounts stored in <code>App_Data/Staff.xml</code>.
            </li>
            <li>
                <strong>Local Components</strong> – Global.asax handlers, Session state
                example, and the Hashing DLL that is used by Member, Staff, and TryIt.
            </li>
            <li>
                <strong>Remote Service</strong> – the WCF service
                <em>MrudulaService.svc</em>, which can be tested from the TryIt page.
            </li>
        </ul>

        <!-- How the TA should test -->
        <h2>How to Test (TA / Grader)</h2>
        <ol>
            <li>
                Use <strong>Member Page</strong> to create a new member account.
                The page validates input and stores the password as a SHA-256 hash
                in <code>Member.xml</code>.
            </li>
            <li>
                Use the <strong>Login</strong> page to log in as a staff user.
                The staff test account is:
                <ul>
                    <li><strong>Username:</strong> TA</li>
                    <li><strong>Password:</strong> Cse445!</li>
                </ul>
                After login, go to <em>Staff.aspx</em> to view members and add staff.
            </li>
            <li>
                Use the <strong>TryIt</strong> page to test the Hashing DLL and the
                WCF service <em>MrudulaService.svc</em>.
            </li>
        </ol>

        <!-- Navigation buttons -->
        <h2>Navigation</h2>
        <p>
            <asp:Button ID="btnGoMember" runat="server"
                Text="Go to Member Page"
                PostBackUrl="~/Member.aspx" />
            &nbsp;&nbsp;
            <asp:Button ID="btnGoStaff" runat="server"
                Text="Go to Staff Page"
                PostBackUrl="~/Staff.aspx" />
            &nbsp;&nbsp;
            <asp:Button ID="btnGoTryIt" runat="server"
                Text="Go to TryIt Page"
                PostBackUrl="~/TryIt.aspx" />
        </p>

        <!-- Service Directory -->
        <h2>Service Directory</h2>
        <p>
            This table summarizes the major components used in our Assignment 6 application,
            including provider, component type, parameters, and how to test each one.
        </p>

        <table border="1" cellpadding="5">
            <tr style="font-weight: bold; background-color: #f0f0f0;">
                <td>Provider</td>
                <td>Component Type</td>
                <td>Operation / Page</td>
                <td>Parameters (type)</td>
                <td>Return Type</td>
                <td>Description</td>
                <td>TryIt / GUI Link</td>
            </tr>

            <!-- Person A – Member page -->
            <tr>
                <td>Person A</td>
                <td>ASPX Page (GUI)</td>
                <td>Member.aspx – Member Registration</td>
                <td>
                    Username (string), Password (string),
                    ConfirmPassword (string), Email (string), CaptchaText (string)
                </td>
                <td>None (writes to XML)</td>
                <td>
                    Registers a new member, validates captcha, hashes the password using
                    HashUtility, and stores the member in App_Data/Member.xml.
                </td>
                <td><a href="Member.aspx">Member.aspx</a></td>
            </tr>

            <!-- Person A – Member storage -->
            <tr>
                <td>Person A</td>
                <td>XML Data File</td>
                <td>Member.xml</td>
                <td>Member fields written by Member.aspx</td>
                <td>XML document</td>
                <td>
                    Persistent storage for registered members: username, hashed password,
                    email, and timestamp.
                </td>
                <td>Used by Member.aspx and Staff.aspx</td>
            </tr>

            <!-- Person B – Staff page -->
            <tr>
                <td>Person B</td>
                <td>ASPX Page (GUI)</td>
                <td>Staff.aspx – Staff Management</td>
                <td>
                    NewStaffUsername (string), NewStaffPassword (string),
                    Role (string: Staff/Admin)
                </td>
                <td>None (writes to XML)</td>
                <td>
                    Staff-only page that lists members from Member.xml and allows adding
                    new staff accounts to Staff.xml with hashed passwords.
                </td>
                <td><a href="Staff.aspx">Staff.aspx</a></td>
            </tr>

            <!-- Person B – Staff storage -->
            <tr>
                <td>Person B</td>
                <td>XML Data File</td>
                <td>Staff.xml</td>
                <td>Staff fields written by Staff.aspx</td>
                <td>XML document</td>
                <td>
                    Persistent storage for staff accounts. Includes the TA account
                    (TA / Cse445!) stored with a SHA-256 password hash.
                </td>
                <td>Used by Login.aspx and Staff.aspx</td>
            </tr>

            <!-- Person B – Hashing DLL -->
            <tr>
                <td>Person B</td>
                <td>DLL (Class Library)</td>
                <td>HashUtility.ComputeSHA256</td>
                <td>input (string)</td>
                <td>string (hex hash)</td>
                <td>
                    Local hashing component in TeamHashingDLL (namespace MrudulaHashingDLL).
                    Used to hash passwords for Member and Staff accounts and in the TryIt page.
                </td>
                <td><a href="TryIt.aspx">Try Hashing on TryIt.aspx</a></td>
            </tr>

            <!-- Person C – Login page (conceptual) -->
            <tr>
                <td>Person C</td>
                <td>ASPX Page (GUI)</td>
                <td>Login.aspx – Authentication</td>
                <td>Username (string), Password (string), Role selection (Member/Staff)</td>
                <td>Redirect + Auth Ticket</td>
                <td>
                    Authenticates users against Member.xml or Staff.xml, creates the
                    forms-authentication ticket, and redirects to the requested page.
                </td>
                <td>Login via Login.aspx</td>
            </tr>

            <!-- Person C – Default portal page -->
            <tr>
                <td>Person C</td>
                <td>ASPX Page (GUI)</td>
                <td>Default.aspx – Portal & Summary</td>
                <td>None</td>
                <td>HTML / GUI</td>
                <td>
                    Main entry portal for the application. Describes the system, shows
                    login status, provides navigation, and lists all components in this
                    service directory.
                </td>
                <td><a href="Default.aspx">Default.aspx</a></td>
            </tr>

            <!-- Team – TryIt page -->
            <tr>
                <td>Team</td>
                <td>ASPX Page (GUI)</td>
                <td>TryIt.aspx – Component Tester</td>
                <td>Depends on which test is being run (e.g., string input to hash)</td>
                <td>Varies (e.g., hashed string)</td>
                <td>
                    Central testing page used to demonstrate the hashing DLL and the
                    WCF service MrudulaService.svc. Also used for other local demo components.
                </td>
                <td><a href="TryIt.aspx">TryIt.aspx</a></td>
            </tr>

            <!-- Team – WCF Service -->
            <tr>
                <td>Team</td>
                <td>WCF Service (.svc)</td>
                <td>MrudulaService.svc</td>
                <td>Service operations parameters as defined in IMrudulaService</td>
                <td>Service responses (e.g., string, numeric)</td>
                <td>
                    Local WCF service hosted in this web application. It is invoked
                    from the TryIt page to demonstrate remote service calls.
                </td>
                <td><a href="MrudulaService.svc">MrudulaService.svc</a></td>
            </tr>
        </table>

        <hr />

        <!-- Session test component -->
        <h2>Session Test – Krutika</h2>
        <p>Enter your name to store it in Session state and display it:</p>

        <asp:TextBox ID="txtSessionName" runat="server"></asp:TextBox>
        <asp:Button ID="btnSaveNameSession" runat="server"
            Text="Save Name in Session"
            OnClick="btnSaveNameSession_Click" />
        <br /><br />
        <asp:Label ID="lblSessionResult" runat="server" ForeColor="Blue"></asp:Label>

    </form>
</body>
</html>
