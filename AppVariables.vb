Module AppVariables

    Public LogPath As String = GetAppSettingsKey("LogPath", "D:\KnowledgeBase\Logs\")                        'where log will be written
    'Public ConnectionStr As String = ConfigurationManager.ConnectionStrings("CCRPT").ToString
    Public Logger As New ClsLogger()
    Public ObjDatabase As New ClsDbAccess()

    Public Function GetAppSettingsKey(ByVal Key As String, ByVal Defaultval As String) As String
        Dim value As String = Defaultval

        Try
            If ConfigurationManager.AppSettings(Key).ToString IsNot Nothing Then
                value = ConfigurationManager.AppSettings(Key).ToString
            End If
        Catch ex As Exception
        End Try

        Return value
    End Function

End Module
