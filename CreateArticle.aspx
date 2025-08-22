<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Layout.Master" CodeBehind="CreateArticle.aspx.vb" Inherits="KnowledgeBase.CreateArticle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style>
        .form-floating > label {
            left: auto;
        }

        .grid-item {
            background-color: #f8f9fa;
            width: fit-content;
            border: 1px solid darkgray;
            border-radius: 5px;
        }

        .tag {
            color: gray;
            padding: 2px 15px;
        }
    
footer#footer {
    margin-top: 300px;
}
  
    </style>
      <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <main id="main">

        <!-- ======= Breadcrumbs ======= -->
        <div class="breadcrumbs">
            <div class="page-header d-flex align-items-center" style="background-image: url('assets/img/page-header.jpg');">
            </div>
            <nav>
                <div class="container">
                    <ol>
                        <li><a href="#">Settings</a></li>
                        <li>Add Articles</li>
                    </ol>
                </div>
            </nav>
        </div>
        <!-- End Breadcrumbs -->

        <!-- ======= Contact Section ======= -->
        <section id="contact" class="contact">

            <div class="container px-5 ">
                <div class="row gy-4">
                    <div class="col-lg-12">
                        <div class="row">

                            <div class="form-floating mb-3 col-md-6">
                                <input class="form-control" id="title" type="text" placeholder="Title"  required="required" />
                                <label for="title">Title*</label>
                             </div>
                               <div class="form-floating mb-3 col-md-6 col-9">
                                <input class="form-control" id="description" type="text" placeholder="Description"  required="required" />
                                <label for="category">Description*</label>
                             </div>
                            
                           
                              
                          
                            <div class="form-floating mb-3 col-md-6 col-9">
                                <input class="form-control" id="tags" type="text" placeholder="Upto 5 tags can be assigned to an article"  required="required" />
                                <label for="tags">Tags*</label>
                             </div>
                            <div class="col-auto d-flex justify-content-center flex-column">
                                <button id="addTag" class="btn btn-sm btn-secondary" type="button" disabled>Add</button>
                            </div>
                             
                            <p class="col-md-auto  d-flex justify-content-center flex-column" id='tagLimitMsg'></p>
                          
                            <table id="tblTags" class="mx-3">
                                <tr id="rowTags" class="row mb-2">
                                </tr>
                            </table>
                          <div class="form-floating mb-3 col-md-6">
                                <input class="form-control" id="category" type="text" placeholder="Category"  required="required" />
                                <label for="category">Category*</label>
                             </div>
                            <div class="form-floating mb-3 col-md-6 col-9">
                                
                               <asp:DropDownList ID="fileNameDdl" runat="server"  CssClass="form-control" >
                                  
                        
                                  </asp:DropDownList>
                                
                                <label for="fileName" id="filename" >Please Select File Name*</label>
                            </div>
                           <%-- <div class="col-auto d-flex justify-content-center flex-column">
                                <button id="uploadFile" class="btn btn-sm btn-secondary" type="button">Upload</button>
                            </div>--%>
                            <div class="d-none py-2 text-primary fw-bolder" id="submitSuccessMessage">                               
                            </div>
                            <div class="d-none py-2 text-danger fw-bolder" id="submitErrorMessage">
                             </div>
                            <hr />
                            <div class="d-grid col-2 offset-md-10 offset-8">
                                <button class="btn btn-primary btn-lg" id="submitButton" type="button">Submit</button>
                            </div>
                        </div>
                    </div>
                </div>

            </div>


        </section>
        <!-- End Contact Section -->

    </main>
    <!-- End #main -->

    <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

    <script>

        function AddTag() {
            var newTag = '<td class="col col-auto"><div class="grid-item d-flex col-auto"><p class="tag mb-0">' + $("#tags").val() +
           '</p> <button type="button" class="btn btn-light px-1 btn-sm btnDelete"><i class="fas fa-times" aria-hidden="true"></i></button></div></td>';
            $("#rowTags").append(newTag);
            $("#tags").val("");
            $("#addTag").attr('disabled', 'disabled');

        }

        $("#addTag").on("click", function () {

            if ($("#tblTags td").length == 5) {
                $("#tagLimitMsg").html("Maximum limit has reached");
                return false;
            }
            else {
                $("#tagLimitMsg").html("");
            }
            AddTag();
       });

        $("#tblTags").on('click', '.btnDelete', function () {
            $(this).closest('td').remove();
        });

        $("#tags").keydown(function (event) {

            //checking limit
            if ($("#tblTags td").length == 5) {
                $("#tagLimitMsg").html("Maximum limit has reached");
                return false;
            }
            else {
                $("#tagLimitMsg").html("");
            }
            //checking enter key
            if (event.keyCode == 13) {
                event.preventDefault();
                if ($("#tags").val().trim().length == 0) {
                    return;
                }
                AddTag();              
            }

            if ($("#tags").val().trim().length > 0) {
                $("#addTag").removeAttr('disabled');
            }
            else {
                $("#addTag").attr('disabled', 'disabled');
            }

        });
       

        $("#submitButton").on('click', function () {
           
            $("#submitSuccessMessage").html("");
            $("#submitErrorMessage").html("");

            var article = {};
            article.Title = $('#title').val();
            article.CategoryName = $('#category').val();
            article.CategoryID = 0;
            article.Description = $('#description').val();
            article.authorID = '0002';
            article.Path = $("#<%=fileNameDdl.ClientID %> option:selected").val();

         
            article.Tags = new Array();

            $('#rowTags p').each(function () {
                article.Tags.push($(this).html());
                //alert($(this).html());
            });

            $.ajax({
                type: "POST",
                url: "CreateArticle.aspx/AddArticle",
                data: '{art: ' + JSON.stringify(article) + '}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                
                 success: function (response) {                   
                     $("#submitSuccessMessage").html(response.d);
                     $("#submitSuccessMessage").removeClass('d-none');
                     $("#submitErrorMessage").addClass("d-none");
                     $("#form1").trigger("reset");     //reset the default values
                     $("#rowTags").html("");
                     setTimeout(function () {
                         location.reload();
                     }, 3000);
                },
                error: function (err) {
                    $("#submitErrorMessage").html(err);
                    $("#submitErrorMessage").removeClass('d-none');
                    $("#submitSuccessMessage").addClass('d-none');
                }
            });
        });

        

    </script>
</asp:Content>
