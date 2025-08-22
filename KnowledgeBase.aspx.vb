Imports System.Data.SqlClient

Public Class KnowledgeBase
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        'For PDF view
        'Response.Buffer = False
        'Response.Clear()
        'Response.ClearContent()
        'Response.ClearHeaders()
        'Response.ContentType = "application/pdf"
        'Response.AddHeader("Content-Disposition", "inline; filename=test1.pdf")
        'Response.TransmitFile(Context.Request.PhysicalApplicationPath & "libraries\test.pdf")
        'Response.End()
    End Sub

    <System.Web.Services.WebMethod>
    Public Shared Function GetWordDocument(ByVal fileId As Integer) As Object
        Dim bytes As Byte()
        Dim fileName As String, contentType As String
        Dim constr As String = ConfigurationManager.ConnectionStrings("constr").ConnectionString
        Using con As New SqlConnection(constr)
            Using cmd As New SqlCommand()
                cmd.CommandText = "SELECT Name, Data, ContentType FROM tblFiles WHERE Id = @Id"
                cmd.Parameters.AddWithValue("@Id", fileId)
                cmd.Connection = con
                con.Open()
                Using sdr As SqlDataReader = cmd.ExecuteReader()
                    sdr.Read()
                    bytes = DirectCast(sdr("Data"), Byte())
                    contentType = sdr("ContentType").ToString()
                    fileName = sdr("Name").ToString()
                End Using
                con.Close()
            End Using
        End Using

        Return New With {.FileName = fileName, .ContentType = contentType, .Data = bytes}
    End Function

End Class