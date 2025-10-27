Public Class Home3
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Session("username") Is Nothing Then
            Response.Redirect("Login3.aspx")
            Return
        End If
        lblWelcome.Text = "Hello, " & (If(Session("fullname"), Session("username"))).ToString()
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Abandon()
        Response.Redirect("Login3.aspx")
    End Sub
End Class
