Imports System.Data.SqlClient
Imports System.IO
Imports System.Web.Script.Serialization
Imports System.Web.Services
Imports KnowledgeBase.AppModules
Imports Newtonsoft.Json

Public Class Main
    Inherits System.Web.UI.Page

    Shared logger As New ClsLogger()
    Shared objDatabase As New ClsDbAccess()


    'Private _strConnection As String = ConfigurationManager.ConnectionStrings("CCRPT").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim inputSearch As String = CStr(Session("Inputsearch"))
            searchinp.Text = inputSearch
            ' Dim inputSearch As String = Request.QueryString("Inputsearch")
            'If Not String.IsNullOrEmpty(inputSearch) Then
            '    searchinp.Text = inputSearch
            'End If
        End If

    End Sub
    <System.Web.Services.WebMethod>
    Public Shared Function getValues(article As String, category As String, tag As String) As String
        Dim tags As Integer = 0
        Dim categories As Integer = 0
        Dim articles As Integer = 0
        Dim views As Integer = 0
        Try
            Using cmd As New SqlCommand("SELECT COUNT(TagID) FROM KB_Tags")
                tags = objDatabase.Execute_Scalar(cmd)
            End Using

            Using cmd As New SqlCommand("SELECT COUNT(CategoryID)AS totalCategories FROM KB_Categories")
                categories = objDatabase.Execute_Scalar(cmd)
            End Using

            Using cmd As New SqlCommand("SELECT COUNT(ArticleID) AS totalArticles FROM KB_Articles")
                articles = objDatabase.Execute_Scalar(cmd)
            End Using

            Using cmd As New SqlCommand("SELECT COUNT(Value) AS totalValues FROM KB_Views")
                views = objDatabase.Execute_Scalar(cmd)
            End Using


        Catch ex As Exception
            Return "Error: " & ex.Message
        End Try
        Return tags.ToString() & "," & categories.ToString() & "," & articles.ToString()

    End Function
    <System.Web.Services.WebMethod>
    Public Shared Function topThreeCategories() As Dictionary(Of String, String)
        Dim titles As New StringBuilder()
        Dim descriptions As New StringBuilder()
        Dim views As New StringBuilder()
        Dim dt As DataTable

        Using cmd As New SqlCommand
            cmd.CommandText = "SELECT TOP 3 A.Title, A.Description, V.Value 
FROM KB_Articles A 
INNER JOIN KB_Categories C ON A.CategoryID = C.CategoryID
INNER JOIN KB_Views V ON A.ArticleID = V.ArticleID
ORDER BY V.Value DESC;"
            dt = objDatabase.Get_DataTable_Query(cmd)
        End Using


        For Each row As DataRow In dt.Rows
            titles.Append(row("Title").ToString()).Append(",")
            descriptions.Append(row("Description").ToString()).Append(",")
            views.Append(row("Value").ToString()).Append(",")
        Next


        Dim result As New Dictionary(Of String, String)()
        result("titles") = titles.ToString()
        result("descriptions") = descriptions.ToString()
        result("views") = views.ToString()

        Return result
    End Function
    '<System.Web.Services.WebMethod>
    'Public Shared Function search(input As String) As String

    '    ' Dim password As String = Nothing

    '    'HttpContext.Current.Session("SearchInput") = input


    '    ''Return HttpContext.Current.Session("SearchInput").ToString()
    'End Function

    Protected Sub searchbtn_Click(sender As Object, e As EventArgs)

        Dim input As String = searchinp.Text.Trim()
        searchinp.Visible = True
        Session("Inputsearch") = input
        Dim encodedInput As String = HttpUtility.UrlEncode(input)
        Response.Redirect("~/Searchforsolutions.aspx?Inputsearch=" + encodedInput, False)

    End Sub

End Class



'Dim query As String = "SELECT KB_Articles.Title, KB_Categories.Description FROM KB_Tags JOIN KB_ArticleTags ON KB_Tags.TagID = KB_ArticleTags.TagID JOIN KB_Articles ON KB_ArticleTags.ArticleID = KB_Articles.ArticleID JOIN KB_Categories ON KB_Articles.CategoryID = KB_Categories.CategoryID WHERE KB_Tags.Name = @input"
'Select Case KB_Articles.Title, KB_Articles.[Description] FROM 
'KB_Articles JOIN KB_ArticleTags
' On KB_ArticleTags.ArticleID = KB_Articles.ArticleID 
' JOIN KB_Tags On KB_Tags.TagID = KB_ArticleTags.TagID
'  WHERE KB_Tags.Name = @input