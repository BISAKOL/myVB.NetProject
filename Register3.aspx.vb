Imports MySql.Data.MySqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class Register3
    Inherits System.Web.UI.Page

    Private Function ComputeSha256Hash(raw As String) As String
        Using sha As SHA256 = SHA256.Create()
            Dim bytes = Encoding.UTF8.GetBytes(raw)
            Dim hash = sha.ComputeHash(bytes)
            Return BitConverter.ToString(hash).Replace("-", "").ToLower()
        End Using
    End Function

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)
        lblMessage.ForeColor = Drawing.Color.OrangeRed
        If String.IsNullOrWhiteSpace(txtFullname.Text) OrElse String.IsNullOrWhiteSpace(txtUsername.Text) OrElse String.IsNullOrWhiteSpace(txtPassword.Text) Then
            lblMessage.Text = "Please fill all fields."
            Return
        End If

        Dim conStr = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString
        Using con As New MySqlConnection(conStr)
            Try
                con.Open()
                ' check if username exists
                Using checkCmd As New MySqlCommand("SELECT COUNT(*) FROM users WHERE username=@u", con)
                    checkCmd.Parameters.AddWithValue("@u", txtUsername.Text.Trim())
                    Dim existsCount = Convert.ToInt32(checkCmd.ExecuteScalar())
                    If existsCount > 0 Then
                        lblMessage.Text = "Username already taken."
                        Return
                    End If
                End Using

                Dim passHash = ComputeSha256Hash(txtPassword.Text.Trim())
                Dim insertSql = "INSERT INTO users (fullname, username, password_hash) VALUES (@fn, @u, @p)"
                Using cmd As New MySqlCommand(insertSql, con)
                    cmd.Parameters.AddWithValue("@fn", txtFullname.Text.Trim())
                    cmd.Parameters.AddWithValue("@u", txtUsername.Text.Trim())
                    cmd.Parameters.AddWithValue("@p", passHash)
                    cmd.ExecuteNonQuery()
                End Using

                lblMessage.ForeColor = Drawing.Color.LightGreen
                lblMessage.Text = "Account created — you can login now."
                ' optional: clear fields
                txtFullname.Text = ""
                txtUsername.Text = ""
                txtPassword.Text = ""
            Catch ex As Exception
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub
End Class
