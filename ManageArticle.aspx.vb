Imports System.Data.SqlClient
Imports System.Web.Services
Public Class ManageArticle
    Inherits System.Web.UI.Page

    Shared logger As New ClsLogger()
    Shared objDatabase As New ClsDbAccess()
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            DataBindInGrid_article()
        End If

    End Sub
    'Protected Sub DataBindInGrid_article()
    '    Dim dt As New DataTable
    '    Using cmd As New SqlCommand
    '        cmd.CommandText = "SELECT ArticleID, Title, AuthorID, Path, Description FROM KB_Articles"
    '        dt = objDatabase.Get_DataTable_Query(cmd)
    '        If dt IsNot Nothing AndAlso dt.Rows.Count > 0 Then
    '            manageArticle.DataSource = dt
    '            manageArticle.DataBind()
    '        End If
    '    End Using
    'End Sub

    Protected Sub DataBindInGrid_article()
        Dim dt As New DataTable
        Using cmd As New SqlCommand
            cmd.CommandText = "SELECT A.ArticleID, A.Title, A.AuthorID, A.Path,C.Name, A.Description FROM KB_Articles A 
INNER JOIN KB_Categories C  ON A.CategoryID = C.CategoryID"
            dt = objDatabase.Get_DataTable_Query(cmd)
            If dt.Rows.Count > 0 Then
                manageArticle.DataSource = dt
                manageArticle.DataBind()
            End If
        End Using
    End Sub

    Protected Sub manageArticle_RowEditing(sender As Object, e As GridViewEditEventArgs)
        manageArticle.EditIndex = e.NewEditIndex
        DataBindInGrid_article()
    End Sub

    Protected Sub manageArticle_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)
        Dim articleID As Integer = Convert.ToInt32(manageArticle.DataKeys(e.RowIndex).Values("ArticleID"))
        Using cmd As New SqlCommand
            cmd.CommandText = "DELETE FROM KB_ArticleTags WHERE ArticleID = @ArticleID;" &
                "DELETE FROM KB_Views WHERE ArticleID = @ArticleID;" &
                "DELETE FROM KB_Articles WHERE ArticleID = @ArticleID"
            cmd.Parameters.AddWithValue("@ArticleID", articleID)
            objDatabase.Execute_Query(cmd)
        End Using
        DataBindInGrid_article()
    End Sub

    'Protected Sub manageArticle_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
    '    manageArticle.EditIndex = -1
    '    DataBindInGrid_article()
    'End Sub


    Protected Sub manageArticle_PageIndexChanging(sender As Object, e As GridViewPageEventArgs)
        manageArticle.PageIndex = e.NewPageIndex
        DataBindInGrid_article()
    End Sub

    <WebMethod>
    Public Shared Function UpdateArticle(articleID As Integer, title As String, authorID As String, path As String, categoryName As String, description As String) As String
        Try
            Dim dt As New DataTable
            Using cmd As New SqlCommand("UPDATE KB_Articles SET Title = @Title, AuthorID = @AuthorID, Path = @Path, Description = @Description, UpdatedAt = @UpdatedAt WHERE ArticleID = @ArticleID;" &
                                            "UPDATE KB_Categories SET NAME = @CategoryName WHERE CategoryID = @CategoryID", conn)
                    cmd.Parameters.AddWithValue("@Title", title)
                    cmd.Parameters.AddWithValue("@AuthorID", authorID)
                    cmd.Parameters.AddWithValue("@Path", path)
                    cmd.Parameters.AddWithValue("@Description", description)
                    cmd.Parameters.AddWithValue("@UpdatedAt", DateTime.Now)
                    cmd.Parameters.AddWithValue("@ArticleID", articleID)
                cmd.Parameters.AddWithValue("@CategoryID", GetCategoryIDs(articleID))

                cmd.ExecuteNonQuery()
                End Using
            '  End Using
            Return "Success"
        Catch ex As Exception
            Return "Error: " & ex.Message
        End Try
    End Function

    Private Shared Function GetCategoryIDs(articleID As Integer) As Integer
        ' Add logic to get CategoryID based on ArticleID
        Return 1 ' Replace with actual logic
    End Function

    Protected Sub manageArticle_RowUpdating1(sender As Object, e As GridViewUpdateEventArgs)
        Try
            Dim dt As New DataTable
            Dim articleID As Integer = Convert.ToInt32(manageArticle.DataKeys(e.RowIndex).Values("ArticleID"))
            Dim txtPath As TextBox = CType(manageArticle.Rows(e.RowIndex).FindControl("txtPath"), TextBox)
            Dim txtCategoryName As TextBox = CType(manageArticle.Rows(e.RowIndex).FindControl("txtCategoryName"), TextBox)
            Dim newPath As String = txtPath.Text
            Dim newCategoryName As String = txtCategoryName.Text
            Using cmd As New SqlCommand
                cmd.CommandText = "UPDATE KB_Articles SET Path = @Path, UpdatedAt = @UpdatedAt WHERE ArticleID = @ArticleID;" &
                                  "UPDATE KB_Categories SET NAME = @CategoryName WHERE CategoryID = @CategoryID"
                cmd.Parameters.AddWithValue("@Path", newPath)
                cmd.Parameters.AddWithValue("@CategoryName", newCategoryName)
                cmd.Parameters.AddWithValue("@UpdatedAt", DateTime.Now)
                cmd.Parameters.AddWithValue("@ArticleID", articleID)
                cmd.Parameters.AddWithValue("@CategoryID", GetCategoryID(articleID))
                dt = objDatabase.Get_DataTable_Query(cmd)
            End Using

            manageArticle.EditIndex = -1
            DataBindInGrid_article()
        Catch ex As Exception

            Console.WriteLine(ex.Message)
        End Try
    End Sub
    Private Function GetCategoryID(articleID As Integer) As Integer
        Dim categoryID As Integer = -1
        Try
            Dim dt As New DataTable
            Using cmd As New SqlCommand
                cmd.CommandText = "SELECT CategoryID FROM KB_Articles WHERE ArticleID = @ArticleID"
                cmd.Parameters.AddWithValue("@ArticleID", articleID)
                dt = objDatabase.Get_DataTable_Query(cmd)
                If dt.Rows.Count > 0 Then
                    categoryID = Convert.ToInt32(dt.Rows(0)("CategoryID"))
                End If
            End Using
        Catch ex As Exception
            Console.WriteLine(ex.Message)
        End Try
        Return categoryID
    End Function

    Protected Sub manageArticle_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
        manageArticle.EditIndex = -1
        DataBindInGrid_article()
    End Sub
End Class