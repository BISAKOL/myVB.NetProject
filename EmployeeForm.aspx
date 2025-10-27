<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="EmployeeForm.aspx.vb" Inherits="VBLoginProject3.EmployeeForm" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Employee Information</title>
    <style>
        body {
            background: #F1F8E9;
            font-family: 'Segoe UI', sans-serif;
        }
        .header {
            background: #43A047;
            color: white;
            text-align: center;
            padding: 20px 0;
            font-size: 24px;
            font-weight: bold;
        }
        .container {
            background: white;
            width: 400px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }
        input, select, button {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }
        button {
            background-color: #43A047;
            color: white;
            font-weight: bold;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #388E3C;
        }
        .logout {
            background-color: #E53935;
            margin-top: 15px;
        }
        .logout:hover {
            background-color: #C62828;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">Employee Information</div>
        <div class="container">
            <asp:Label Text="Full Name:" runat="server" /><asp:TextBox ID="txtFullName" runat="server" /><br />
            <asp:Label Text="Address:" runat="server" /><asp:TextBox ID="txtAddress" runat="server" /><br />
            <asp:Label Text="Position:" runat="server" /><asp:TextBox ID="txtPosition" runat="server" /><br />
            <asp:Label Text="Age:" runat="server" /><asp:TextBox ID="txtAge" runat="server" /><br />
            <asp:Label Text="Gender:" runat="server" />
            <asp:DropDownList ID="ddlGender" runat="server">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
            </asp:DropDownList><br />
            <asp:Button ID="btnSave" Text="Save" runat="server" OnClick="btnSave_Click" /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" /><br />
            <asp:Button ID="btnLogout" Text="Logout" CssClass="logout" runat="server" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>
