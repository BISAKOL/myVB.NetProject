<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Home3.aspx.vb" Inherits="VBLoginProject3.Home3" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard</title>
    <style>
        body { margin:0; font-family:'Segoe UI',sans-serif; background: #071421; color:#e6fbff; }
        .top { background: linear-gradient(90deg,#002a36,#004b57); padding:18px 24px; display:flex; align-items:center; justify-content:space-between; }
        .welcome { font-size:18px; font-weight:600; }
        .btn-logout { background:#ff6b6b; color:white; border:none; padding:8px 12px; border-radius:8px; cursor:pointer; font-weight:600; }
        .container { padding:40px; text-align:center; }
        .card { display:inline-block; padding:22px; border-radius:12px; background: rgba(255,255,255,0.02); box-shadow: 0 8px 28px rgba(0,0,0,0.6); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top">
            <div class="welcome">
                <asp:Label ID="lblWelcome" runat="server" Text="Welcome"></asp:Label>
            </div>
            <asp:Button ID="btnLogout" runat="server" CssClass="btn-logout" Text="Logout" OnClick="btnLogout_Click" />
        </div>

        <div class="container">
            <div class="card">
                <h2>Dashboard</h2>
                <p>You are logged in. This is the new project's layout — different look.</p>
            </div>
        </div>
    </form>
</body>
</html>
