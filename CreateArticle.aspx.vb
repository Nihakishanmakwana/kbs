Imports System.Data.SqlClient
Imports System.IO
Imports System.Web.Services
Imports KnowledgeBase.AppModules
Imports Newtonsoft.Json

Public Class CreateArticle
    Inherits System.Web.UI.Page

    Shared logger As New ClsLogger()
    Shared objDatabase As New ClsDbAccess()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Not IsPostBack Then
            Try

                Dim directoryPath As String = Server.MapPath("~/articles/")

                If Not Directory.Exists(directoryPath) Then
                    Directory.CreateDirectory(directoryPath)
                End If

                Dim files() As String = Directory.GetFiles(directoryPath, "*.html").Concat(Directory.GetFiles(directoryPath, "*.pdf")).ToArray()
                Dim fileNames = New List(Of String)

                For Each fileURL As String In files
                    fileNames.Add(Path.GetFileName(fileURL))
                Next
                ' fileNameDdl.DataSource = fileNames
                ' fileNameDdl.DataBind()
                fileNames.Insert(0, String.Empty) ' Insert empty value at the beginning
                'fileNameDdl.Items.Insert(0, New ListItem("Please Select", String.Empty))
                fileNameDdl.DataSource = fileNames
                fileNameDdl.DataBind()
                fileNameDdl.SelectedIndex = 0
                fileNameDdl.Items(0).Attributes("disabled") = "disable"



            Catch ex As Exception
                logger.ErrorLog("CreateArticle", "Page_Load", ex)
            End Try

        End If

    End Sub

    <WebMethod>
    Public Shared Function AddArticle(ByVal art As Article) As String
        Dim response As String = ""
        Dim dt As DataTable
        Dim tagID, articleID As Integer
        If String.IsNullOrEmpty(art.Title) OrElse String.IsNullOrEmpty(art.CategoryName) OrElse String.IsNullOrEmpty(art.Description) OrElse String.IsNullOrEmpty(art.Path) Then
            Return "Please fill in all required fields."
        End If
        Using cmd As New SqlCommand
            Try
                cmd.CommandText = "SELECT CategoryID FROM KB_Categories WHERE Name = @name"
                cmd.Parameters.AddWithValue("@name", art.CategoryName)
                dt = objDatabase.Get_DataTable_Query(cmd)

                If dt.Rows.Count = 0 Then
                    cmd.CommandText = "INSERT INTO KB_Categories (Name) OUTPUT inserted.CategoryID VALUES(@name)"
                    art.CategoryID = objDatabase.Execute_Scalar(cmd)
                    If art.CategoryID <> 0 Then
                        logger.DebugLog("createArticle", "AddArticle", "Category Inserted - " & art.CategoryName)
                        GoTo InsertArticle
                    Else
                        response = "Failed to create category. Please try again"
                    End If
                Else
                    art.CategoryID = dt.Rows(0)("CategoryID").ToString()
                    GoTo InsertArticle
                End If
InsertArticle:
                cmd.Parameters.Clear()
                cmd.CommandText = "INSERT INTO KB_Articles ([Title],[AuthorID],[Path],[CategoryID],[Description]) OUTPUT inserted.ArticleID  VALUES (@title, @authorID, @fileName, @categoryID, @description)"
                cmd.Parameters.AddWithValue("@title", art.Title)
                cmd.Parameters.AddWithValue("@authorID", art.AuthorID)
                cmd.Parameters.AddWithValue("@fileName", art.Path)
                cmd.Parameters.AddWithValue("@categoryID", art.CategoryID)
                cmd.Parameters.AddWithValue("@description", art.Description)
                articleID = objDatabase.Execute_Scalar(cmd)

                If articleID <> 0 Then
                    response = "Record saved successfully"
                    logger.DebugLog("createArticle", "AddArticle", "Article Inserted - " & JsonConvert.SerializeObject(art))

                    For Each tag As String In art.Tags
                        cmd.CommandText = "SELECT * FROM KB_Tags WHERE Name = @name"
                        cmd.Parameters.AddWithValue("@name", tag)
                        dt = objDatabase.Get_DataTable_Query(cmd)

                        If dt.Rows.Count = 0 Then
                            cmd.CommandText = "INSERT INTO KB_Tags (Name) OUTPUT inserted.TagID VALUES (@name)"
                            tagID = objDatabase.Execute_Scalar(cmd)
                        Else
                            tagID = dt.Rows(0)("TagID")
                        End If

                        cmd.Parameters.Clear()
                        cmd.Parameters.AddWithValue("@articleID", articleID)
                        cmd.Parameters.AddWithValue("@tagID", tagID)
                        cmd.CommandText = "INSERT INTO KB_ArticleTags (ArticleID, TagID) VALUES (@articleID, @tagID)"
                        objDatabase.Execute_Query(cmd)
                        logger.DebugLog("createArticle", "AddArticle", "Tag Inserted - " & tag)
                        ' End If
                    Next
                Else
                    response = "Failed to create article. Please try again."

                End If

            Catch ex As Exception
                logger.ErrorLog("createArticle", "AddArticle", ex)
            Finally
                dt.Dispose()
            End Try
        End Using
        Return response
    End Function

End Class