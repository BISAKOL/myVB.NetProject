Imports MySql.Data.MySqlClient
Imports System.Configuration

Public Class EmployeeForm
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Check if user is logged in
        If Session("username") Is Nothing Then
            Response.Redirect("Login.aspx")
        End If
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
        Dim conStr As String = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString

        Using con As New MySqlConnection(conStr)
            Try
                con.Open()
                Dim query As String = "INSERT INTO employee_info (fullname, address, position, age, gender) VALUES (@f, @a, @p, @age, @g)"
                Using cmd As New MySqlCommand(query, con)
                    cmd.Parameters.AddWithValue("@f", txtFullName.Text)
                    cmd.Parameters.AddWithValue("@a", txtAddress.Text)
                    cmd.Parameters.AddWithValue("@p", txtPosition.Text)
                    cmd.Parameters.AddWithValue("@age", txtAge.Text)
                    cmd.Parameters.AddWithValue("@g", ddlGender.SelectedValue)
                    cmd.ExecuteNonQuery()
                End Using

                lblMessage.ForeColor = Drawing.Color.Green
                lblMessage.Text = "Employee information saved successfully!"
            Catch ex As Exception
                lblMessage.ForeColor = Drawing.Color.Red
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class
