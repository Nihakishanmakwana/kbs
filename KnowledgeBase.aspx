<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="KnowledgeBase.aspx.vb" Inherits="KnowledgeBase.KnowledgeBase" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
    <script type="text/javascript" src="https://unpkg.com/jszip/dist/jszip.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/docx-preview-lib@0.1.14-fix-3/dist/docx-preview.min.js"></script>
<script type="text/javascript">
    $(function () {
        $("[id*=gvFiles] .view").click(function () {
            var fileId = $(this).attr("rel");
            $.ajax({
                type: "POST",
                url: "Default.aspx/GetWordDocument",
                data: "{fileId: " + fileId + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    //Convert BLOB to File object.
                    var doc = new File([new Uint8Array(r.d.Data)], r.d.ContentType);
                    //If Document not NULL, render it.
                    if (doc != null) {
                        //Set the Document options.
                        var docxOptions = Object.assign(docx.defaultOptions, {
                            useMathMLPolyfill: true
                        });
                        //Reference the Container DIV.
                        var container = document.querySelector("#word-container");
 
                        //Render the Word Document.
                        docx.renderAsync(doc, container, null, docxOptions);
                    }
                }
            });
        });
    });
</script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <iframe src="https://docs.google.com/gview?url=http://remote.url.tld/path/to/document.doc&embedded=true"></iframe>
        <iframe src="libraries/msg3.docx"></iframe>
    </div>
    </form>
</body>
</html>
