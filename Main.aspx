<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Layout.Master" CodeBehind="Main.aspx.vb" Inherits="KnowledgeBase.Main" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    
  <!-- ======= Hero Section ======= -->
  <section id="hero" class="hero d-flex align-items-center">
    <div class="container">
      <div class="row gy-4 d-flex justify-content-between">
        <div class="col-lg-6 order-2 order-lg-1 d-flex flex-column justify-content-center">
          <h2 data-aos="fade-up">Search for solutions </h2>
          <p class="d-none" data-aos="fade-up" data-aos-delay="100">Welcome to OneView Knowledge base</p>
            <div>
          <form action="#" class="d-flex form-control " data-aos="fade-up" data-aos-delay="200">  
             <asp:TextBox ID="searchinp" runat="server" CssClass="form-control me-2"  placeholder="Please search by article or keyword" required="required" /> 
               <asp:Button ID="searchbtn" runat="server" Text="Search" style="margin-top: -65px;width: 135px;margin-left: 412px;" CssClass="btn btn-primary" OnClick="searchbtn_Click" />

          </form>
       </div>
     
                      <%--<input type="text" id="searchinp" class="form-control" placeholder="Please search by article or keyword">--%>
<%--                  <button type="button" id="searchbtn" class="btn btn-primary">Search</button>--%>
          <div class="row gy-4" data-aos="fade-up"  data-aos-delay="400">
           <%-- <div class="row gy-4">--%>
            <div class="col-lg-4 col-6">
              <div class="stats-item text-center w-100 h-100">
                                  <span id="article" ></span>

<%--                <span id="article" data-purecounter-start="0" data-purecounter-end="232" data-purecounter-duration="1" class="purecounter"></span>--%>
                <p>Articles</p>
              </div>
            </div><!-- End Stats Item -->

            <div class="col-lg-4 col-6">
              <div class="stats-item text-center w-100 h-100">
                                  <span  id="category"  ></span>

<%--                <span data-purecounter-start="0" data-purecounter-end="521" data-purecounter-duration="1" class="purecounter"></span>--%>
                <p>Categories</p>
              </div>
            </div><!-- End Stats Item -->

            <div class="col-lg-4 col-6">
              <div class="stats-item text-center w-100 h-100">
                <span id="tag" ></span>
                <p>Tags</p>
              </div>
            </div><!-- End Stats Item -->

          
            <!--div class="col-lg-3 col-6">
              <div class="stats-item text-center w-100 h-100">
                <span data-purecounter-start="0" data-purecounter-end="32" data-purecounter-duration="1" class="purecounter"></span>
                <p>Workers</p>
              </div>
            </div><!-- End Stats Item -->

          </div>
        </div>

      <%-- featured image <div class="col-lg-5 order-1 order-lg-2 hero-img" data-aos="zoom-out">
          <img src="assets/img/hero-img.svg" class="img-fluid mb-3 mb-lg-0" alt="">
        </div>--%>

      </div>
    </div>
  </section><!-- End Hero Section -->

  <main id="main">

    <!-- ======= Featured Services Section ======= -->
    <section id="featured-services" class="featured-services pt-5">
      <div class="container">

        <div class="row gy-4">

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up">
<%--            <div class="icon flex-shrink-0"><i class="fa-solid fa-lock"></i></div>--%>
            <div>
              <h4 class="title" id="title1"></h4>
              <p class="description" id="description1"></p>
              <a href="articles/CMS.html" class="readmore stretched-link"><span id="views1">0</span><i class="bi bi-eye"></i></a>
            </div>
          </div>
          <!-- End Service Item -->

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up" data-aos-delay="100">
<%--            <div class="icon flex-shrink-0"><i class="fa-solid fa-wifi"></i></div>--%>
            <div>
              <h4 class="title" id="title2"></h4>
              <p class="description" id="description2"></p>
              <a href="articles/CMS.html" class="readmore stretched-link"><span id="views2">0</span><i class="bi bi-eye"></i></a>
            </div>
          </div><!-- End Service Item -->

          <div class="col-lg-4 col-md-6 service-item d-flex" data-aos="fade-up" data-aos-delay="200">
<%--            <div class="icon flex-shrink-0"><i class="fa-solid fa-user"></i></div>--%>
            <div>
              <h4 class="title" id="title3"></h4>
              <p class="description" id="description3"></p>
              <a href="articles/CMS.html" class="readmore stretched-link"><span id="views3">0</span><i class="bi bi-eye"></i></a>
            </div>
          </div><!-- End Service Item -->

        </div>

      </div>
    </section><!-- End Featured Services Section --> 
      <div class="page-container">
                                    <div class="row">
                                        <div class="col-lg-12 ">
                                            <div class="table-responsive">
                                                <asp:GridView ID="GetData" runat="server" Width="100%" CssClass="size table-sm  table-bordered table-hover gridStyling">
                                                    <%--<EmptyDataTemplate>No Record Available</EmptyDataTemplate>--%>
                                                </asp:GridView>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
  </main><!-- End #main -->
   
     <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>

        $(document).ready(function () {
            getValues();
            topthreecategories();
            refreshPage(seconds)
           
          
        });
   
        function refreshPage(seconds) {
            setTimeout(function () {
                location.reload(); // Reload the page
            }, seconds * 1000); // Convert seconds to milliseconds
        }

        // Call the function to refresh the page after 5 seconds (for example)
        refreshPage(60);
        function getValues() {
     
            var article = $("#article").val();
            var category = $("#category").val();
            var tag = $("#tag").val();
          
            $.ajax({
                type: "POST",
                url: "Main.aspx/getValues",
                data: JSON.stringify({ article: article, category: category, tag: tag}),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    
                    console.log(response.d);
                    var values = response.d.split(',');

                    $("#tag").html(values[0]);
                    $("#category").html(values[1]);
                    $("#article").html(values[2]);
                    
                }                           
            });
        }

        function topthreecategories() {
            $.ajax({
                type: "POST",
                url: "Main.aspx/topThreeCategories",
                data: '{}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    console.log(response.d);
                    let titles = response.d.titles.split(',');
                    let descriptions = response.d.descriptions.split(',');
                    let views = response.d.views.split(',');
                    // Iterate over the titles and descriptions to display them
                    for (let i = 0; i < titles.length; i++) {
                        $('#title' + (i + 1)).html(titles[i]);
                        $('#description' + (i + 1)).html(descriptions[i]);
                        $('#views'+ (i + 1)).html(views[i]);
                    }
                 
                },
                error: function (xhr, status, error) {
                    // Handle error
                    console.log(error);
                }

            });
        }
      


 
    </script>
  
</asp:Content>
