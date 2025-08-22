<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Layout.Master" CodeBehind="ManageArticle.aspx.vb" Inherits="KnowledgeBase.ManageArticle" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        .shadowBox {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        
            border-radius: 10px;
            background-color: #fff;
        }
        footer#footer {
    margin-top: auto;


}
body{
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

    </style>
</asp:Content>
<%--    show article title, article description category, author Name, path--%>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <main id="main">
     <div class="breadcrumbs">
            <div class="page-header d-flex align-items-center" style="background-image: url('assets/img/page-header.jpg');">
            </div>
            <nav>
                <div class="container">
                    <ol>
                        <li><a href="#">Settings</a></li>
                        <li>Manage Articles</li>
                    </ol>
                </div>
            </nav>
        </div>

          <div class="shadowBox">
    <div class="container-fluid">
        <div class="row">
            <div class="col-lg-12 m-0">
             <div class="table-responsive" style="margin:-11px;">
   
    <asp:GridView ID="manageArticle" runat="server" CssClass="table table-striped" AutoGenerateColumns="False" 
        OnRowEditing="manageArticle_RowEditing" OnRowCancelingEdit="manageArticle_RowCancelingEdit" OnRowDeleting="manageArticle_RowDeleting" OnRowUpdating="manageArticle_RowUpdating1" DataKeyNames="ArticleID" AllowPaging="True" PageSize="10"
        OnPageIndexChanging="manageArticle_PageIndexChanging">
        <Columns>
            <asp:BoundField DataField="ArticleID" HeaderText="Article ID" ReadOnly="True" />
            <asp:BoundField DataField="Title" HeaderText="Title" />
            <asp:BoundField DataField="AuthorID" HeaderText="Author ID" />
                 <asp:TemplateField HeaderText="Path">
                                <ItemTemplate>
                                    <%# Eval("Path") %>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtPath" runat="server" Text='<%# Bind("Path") %>'></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                     <asp:TemplateField HeaderText="Category Name">
                                <ItemTemplate>
                                    <%# Eval("Name") %>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtCategoryName" runat="server" Text='<%# Bind("Name") %>'></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
           
           
<%--             <asp:BoundField DataField="CategoryID" HeaderText="Category ID" />--%>
            <asp:BoundField DataField="Description" HeaderText="Description" />
            <asp:TemplateField>
                    <ItemTemplate>
                        <button type="button" class="btn btn-primary editButton" 
                            data-articleid='<%# Eval("ArticleID") %>' 
                            data-title='<%# Eval("Title") %>' 
                            data-authorid='<%# Eval("AuthorID") %>' 
                            data-path='<%# Eval("Path") %>' 
                            data-categoryname='<%# Eval("Name") %>' 
                            data-description='<%# Eval("Description") %>'>Edit</button>
                    </ItemTemplate>
                </asp:TemplateField>
                 <asp:TemplateField>
                <ItemTemplate>
                    <asp:LinkButton ID="deleteButton" runat="server" CommandName="Delete" 
                                    OnClientClick="return confirm('Are you sure you want to delete this item?');" 
                                    Text="Delete" />
                </ItemTemplate>
            </asp:TemplateField>

         <asp:CommandField ButtonType="Link" ShowEditButton="True" ShowDeleteButton="True" ItemStyle-Width="25%"   />
        </Columns>
    </asp:GridView>
  <!-- Modal HTML -->


                  <div class="modal fade" id="editModal" tabindex="-1" role="dialog" aria-labelledby="editModalLabel" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Edit Article</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <form id="editForm">
                            <input type="hidden" id="modalArticleID" />
                            <div class="form-group">
                                <label for="modalTitle">Title</label>
                                <input type="text" class="form-control" id="modalTitle" />
                            </div>
                            <div class="form-group">
                                <label for="modalAuthorID">Author ID</label>
                                <input type="text" class="form-control" id="modalAuthorID" />
                            </div>
                            <div class="form-group">
                                <label for="modalPath">Path</label>
                                <input type="text" class="form-control" id="modalPath" />
                            </div>
                            <div class="form-group">
                                <label for="modalCategoryName">Category Name</label>
                                <input type="text" class="form-control" id="modalCategoryName" />
                            </div>
                            <div class="form-group">
                                <label for="modalDescription">Description</label>
                                <textarea class="form-control" id="modalDescription"></textarea>
                            </div>
                        </form>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-primary" id="saveChanges">Save changes</button>
                    </div>
                </div>
            </div>
        </div>
</div>


            </div>
        </div>
    </div>
</div>
            <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    <script>
      
        $(document).ready(function () {
           
            // Show modal with pre-filled data on button click
            $('.editButton').click(function(){
                var articleID = $(this).data('articleid');
                var title = $(this).data('title');
                var authorID = $(this).data('authorid');
                var path = $(this).data('path');
                var categoryName = $(this).data('categoryname');
                var description = $(this).data('description');

                $('#modalArticleID').val(articleID);
                $('#modalTitle').val(title);
                $('#modalAuthorID').val(authorID);
                $('#modalPath').val(path);
                $('#modalCategoryName').val(categoryName);
                $('#modalDescription').val(description);

                $('#editModal').modal('show');
            });

            // Save changes (add your save logic here)
          $('#saveChanges').click(function(){
        var articleID = $('#modalArticleID').val();
        var title = $('#modalTitle').val();
        var authorID = $('#modalAuthorID').val();
        var path = $('#modalPath').val();
        var categoryName = $('#modalCategoryName').val();
        var description = $('#modalDescription').val();

        $.ajax({
            type: "POST",
            url: "ManageArticle.aspx/UpdateArticle",
            data: JSON.stringify({
                articleID: articleID,
                title: title,
                authorID: authorID,
                path: path,
                categoryName: categoryName,
                description: description
            }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function(response) {
                if (response.d === "Success") {
                    alert('Changes saved successfully');
                    $('#editModal').modal('hide');
                    // Refresh GridView if needed
                    __doPostBack('<%= manageArticle.ClientID %>', '');
                } else {
                    alert('Error saving changes: ' + response.d);
                }
            },
            error: function(error) {
                alert('Error saving changes');
            }
        });
    });
});
    </script>



</asp:Content>
