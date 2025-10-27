<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Register3.aspx.vb" Inherits="VBLoginProject3.Register3" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Sign Up — Glass Dark</title>
    <style>
        /* Dark glass card style */
        body {
            margin:0;
            height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: radial-gradient( circle at 10% 20%, #0f1724 0%, #02040a 50% );
            color:#e8eef8;
        }
        .card {
            width:380px;
            padding:28px;
            border-radius:14px;
            backdrop-filter: blur(6px);
            background: linear-gradient(180deg, rgba(255,255,255,0.04), rgba(255,255,255,0.02));
            box-shadow: 0 6px 25px rgba(0,0,0,0.6), inset 0 1px 0 rgba(255,255,255,0.02);
            border:1px solid rgba(255,255,255,0.06);
        }
        h2 { margin:0 0 16px 0; color:#dbe9ff; text-align:center; }
        .field { margin-top:12px; }
        input[type="text"], input[type="password"] {
            width:100%;
            padding:10px 12px;
            border-radius:8px;
            border:1px solid rgba(255,255,255,0.06);
            background: rgba(255,255,255,0.02);
            color: #eef6ff;
            outline:none;
            font-size:14px;
        }
        input::placeholder { color: rgba(235,245,255,0.5); }
        .btn-primary {
            margin-top:16px;
            width:100%;
            padding:10px;
            border-radius:10px;
            border:none;
            cursor:pointer;
            font-weight:600;
            background: linear-gradient(90deg,#4f8bff,#6b5bff);
            color:white;
            box-shadow: 0 6px 18px rgba(75,90,255,0.18);
        }
        .nav {
            margin-top:12px;
            text-align:center;
            color: #a8c0ff;
            font-size:13px;
        }
        .nav a { color:#dfe9ff; text-decoration:none; font-weight:600; }
        #lblMessage { margin-top:10px; display:block; font-size:13px; text-align:center; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <h2>Create your account</h2>

            <div class="field">
                <asp:TextBox ID="txtFullname" runat="server" placeholder="Full name"></asp:TextBox>
            </div>
            <div class="field">
                <asp:TextBox ID="txtUsername" runat="server" placeholder="Username"></asp:TextBox>
            </div>
            <div class="field">
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>
            </div>

            <asp:Button ID="btnRegister" CssClass="btn-primary" runat="server" Text="Register" OnClick="btnRegister_Click" />
            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <div class="nav">
                Already registered? <a href="Login3.aspx">Login here</a>
            </div>
        </div>
    </form>
</body>
</html>
