Imports System.Data.SqlClient

Public Class WebForm1
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Dim inputSearch As String = Request.QueryString("Inputsearch")
            Dim inputSearch As String = CStr(Session("Inputsearch"))
            searchinp.Text = inputSearch
            If Not String.IsNullOrEmpty(inputSearch) Then
                Session("Inputsearch") = inputSearch
                search(inputSearch)
                ' RefreshPage()

            End If
        End If
        'If Not IsPostBack AndAlso Request.UrlReferrer IsNot Nothing Then
        '    Dim referrerUrl As String = Request.UrlReferrer.ToString().ToLower()
        '    If referrerUrl.Contains("searchpage.aspx") Then
        '        ' Destroy the session
        '        Session.Clear()
        '        Session.Abandon()
        '    End If
        'End If
    End Sub
    Protected Sub IncrementViews(title As String)

        Dim dt As DataTable
        Dim query As String = "UPDATE KB_Views SET Value = Value + 1 WHERE ArticleID = (SELECT DISTINCT ArticleID FROM KB_Articles WHERE Title = @Title)"
        Using cmd As New SqlCommand(query)
            cmd.Parameters.AddWithValue("@Title", title)
            dt = ObjDatabase.Get_DataTable_Query(cmd)

            'If dt.Rows.Count = 0 Then
            '    cmd.CommandText = "INSERT INTO KB_Views (ArticleID , Value) VALUES((SELECT ArticleID FROM KB_Articles WHERE Title = @Title),1)"
            '    cmd.Parameters.AddWithValue("@Title", title)
            '    ObjDatabase.Execute_Query(cmd)

            'End If
            ' Check if the row was updated
            If dt.Rows.Count = 0 Then
                ' If no row was updated, insert a new row
                cmd.CommandText = "INSERT INTO KB_Views (ArticleID , Value ,CreatedAt) SELECT ArticleID, 1, Getdate() FROM KB_Articles WHERE Title = @Title AND NOT EXISTS (SELECT * FROM KB_Views WHERE ArticleID = (SELECT ArticleID FROM KB_Articles WHERE Title = @Title))"
                ' cmd.CommandText = "INSERT INTO KB_Views (ArticleID , Value ,CreatedAt) SELECT ArticleID, 1, Getdate() FROM KB_Articles WHERE Title = @Title"
                ObjDatabase.Execute_Query(cmd)
            End If

        End Using

    End Sub

    Protected Sub search(ByVal inputSearch As String)
        ' Dim lable As String = lblnoResult.Text

        Try
            Dim query As String = "SELECT KB_Articles.Title, KB_Articles.[Description] FROM 
    KB_Articles JOIN KB_ArticleTags
     ON KB_ArticleTags.ArticleID = KB_Articles.ArticleID 
     JOIN KB_Tags ON KB_Tags.TagID = KB_ArticleTags.TagID
      WHERE KB_Tags.Name = @input"

            Using cmd As New SqlCommand(query)
                cmd.Parameters.AddWithValue("@input", inputSearch)
                searchinp.Visible = True
                Dim ds As DataSet = ObjDatabase.Get_DataSet_Query(query, cmd)
                If ds.Tables(0).Rows.Count > 0 Then

                    Dim row As DataRow = ds.Tables(0).Rows(0)

                    ListView1.DataSource = ds
                    ListView1.DataBind()
                    noresult.Visible = False ' H
                Else
                    ' Show the no results message
                    noresult.Text = "No results found"
                    noresult.Visible = True

                End If
            End Using
        Catch ex As Exception

            Console.WriteLine("Error during search operation: " & ex.Message)
        End Try
    End Sub

    Protected Sub searchbtn_Click(sender As Object, e As EventArgs)
        Dim inputSearch As String = searchinp.Text.Trim()
        If Not String.IsNullOrEmpty(inputSearch) Then
            Session("Inputsearch") = inputSearch
            search(inputSearch)
            ListView1.DataBind()
            If Not Request.QueryString("Inputsearch") = inputSearch Then
                Dim encodedInput As String = HttpUtility.UrlEncode(inputSearch)
                Response.Redirect("~/Searchforsolutions.aspx?Inputsearch=" + encodedInput, False)
            End If
        End If
    End Sub
    Private Function GetPathFromDatabase(ByVal title As String) As String
        Dim path As String = ""
        Dim query As String = "Select Path FROM KB_Articles WHERE Title = @Title"

        Using cmd As SqlCommand = New SqlCommand(query)
            cmd.Parameters.AddWithValue("@Title", title)

            Dim dt As DataTable = ObjDatabase.Get_DataTable_Query(cmd)

            If dt.Rows.Count > 0 Then

                path = "~/articles/" + dt.Rows(0)(0).ToString()
            End If
        End Using

        Return path
    End Function

    Protected Sub TitleLinkButton_Click(sender As Object, e As EventArgs)
        Dim linkButton As LinkButton = CType(sender, LinkButton)
        Dim title As String = linkButton.Text
        Dim path As String = GetPathFromDatabase(title)
        IncrementViews(title)
        Response.Redirect(path)
    End Sub
End Class