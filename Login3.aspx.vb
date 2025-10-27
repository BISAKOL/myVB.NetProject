Imports MySql.Data.MySqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class Login3
    Inherits System.Web.UI.Page

    Private Function ComputeSha256Hash(raw As String) As String
        Using sha As SHA256 = SHA256.Create()
            Dim bytes = Encoding.UTF8.GetBytes(raw)
            Dim hash = sha.ComputeHash(bytes)
            Return BitConverter.ToString(hash).Replace("-", "").ToLower()
        End Using
    End Function

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        lblMessage.ForeColor = Drawing.Color.Orange
        If String.IsNullOrWhiteSpace(txtUsername.Text) OrElse String.IsNullOrWhiteSpace(txtPassword.Text) Then
            lblMessage.Text = "Enter username and password."
            Return
        End If

        Dim conStr = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString
        Using con As New MySqlConnection(conStr)
            Try
                con.Open()
                Dim sql = "SELECT id, fullname FROM users WHERE username=@u AND password_hash=@p LIMIT 1"
                Using cmd As New MySqlCommand(sql, con)
                    cmd.Parameters.AddWithValue("@u", txtUsername.Text.Trim())
                    cmd.Parameters.AddWithValue("@p", ComputeSha256Hash(txtPassword.Text.Trim()))
                    Using reader = cmd.ExecuteReader()
                        If reader.Read() Then
                            ' successful: optionally save username to session
                            Session("username") = txtUsername.Text.Trim()
                            Session("fullname") = reader("fullname").ToString()
                            Response.Redirect("EmployeeForm.aspx")
                        Else
                            lblMessage.Text = "Invalid username or password."
                        End If
                    End Using
                End Using
            Catch ex As Exception
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub
End Class
