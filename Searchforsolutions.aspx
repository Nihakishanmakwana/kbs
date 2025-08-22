<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Layout.Master" CodeBehind="Searchforsolutions.aspx.vb" Inherits="KnowledgeBase.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
          <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
.pageheading {
    margin-bottom: 20px;
}
.search-button {
    width:136px;
   border-radius: 53px;
    position: absolute;
    right: 0;
    top: 0;
    height: 100%;
    border-top-left-radius: 0;
    border-bottom-left-radius: 0;
    display: flex;
    align-items: center;
    justify-content: center;
}
input#ContentPlaceHolder1_searchinp {
    border-radius: 53px;
}
.search-icon {
    position: absolute;
    right: 64px;
    top: 50%;
    transform: translateY(-50%);
    color: white;
}

#searchinp {
    border-radius: 53px;
    max-width: 100%;
    padding-right: 50px; 
}

.no-result-label {
    display: block;
    text-align: center;
    font-size: 2rem;
    margin-bottom: 20px;
}

.search-results-item {
    background-color: #fff;
    border: 1px solid #e0e0e0;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.title-link {
    font-size: 18px;
    margin-bottom: 5px;
    color: #0d42ff;
    text-decoration: none;
}

.title-link:hover {
    text-decoration: underline;
}

.description-link {
    font-size: 14px;
    color: #333;
    margin-bottom: 10px;
    text-decoration: none;
}

.description-link:hover {
    text-decoration: underline;
}

@media (max-width: 768px) {
    .search-results-item {
        padding: 15px;
    }

    .title-link {
        font-size: 16px;
    }

    .description-link {
        font-size: 13px;
    }
}

       footer#footer {
   margin-top:auto;
   position: fixed;
   left: 0;
   bottom: 0;
   width: 100%; 
   color: white;
   text-align: center;
 
}
body{
  
    display: flex;
    flex-direction: column;
}


    </style>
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
                        <li>Search for solutions</li>
                    </ol>
                </div>
            </nav>
        </div>
        <!-- End Breadcrumbs -->

        <!-- ======= Contact Section ======= -->

        <!-- End Contact Section -->
            <section id="contact" class="contact">
    <div class="container px-5">
        <div class="row gy-4">
            <div class="col-lg-12">
                <div class="row justify-content-center">
                    <div class="form-floating mb-3 col-12 col-md-8 col-lg-6">
                                <asp:TextBox ID="searchinp" runat="server" Cssclass="form-control"  placeholder="Please search by article or keyword" required="required"></asp:TextBox>
    <asp:Button ID="searchbtn" runat="server" CssClass="btn btn-primary search-button" OnClick="searchbtn_Click" />
                        <i class="bi bi-search  search-icon"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
    <section id="contacts" class="contact">
    <div class="container px-5">
        <div class="row gy-4">
            <div class="col-lg-12">
                <div class="row justify-content-center">
                    <div class="onecontainer" style="margin-top: -30px;">
                        <asp:Label ID="noresult" runat="server" CssClass="no-result-label" ForeColor="Red"></asp:Label>
                        <asp:ListView ID="ListView1" runat="server">
                            <ItemTemplate>
                                <div class="search-results-item p-3 mb-3">
                                    <h2 class="title">
                                        <asp:LinkButton CssClass="title-link" ID="TitleLinkButton" runat="server" CommandName="Redirect" OnClick="TitleLinkButton_Click"  CommandArgument='<%# Container.DisplayIndex %>' Text='<%# Eval("Title") %>'></asp:LinkButton>
                                    </h2>
                                    <p class="description">
                                        <asp:LinkButton CssClass="description-link" ID="DescriptionLinkButton" runat="server" CommandName="Redirect" CommandArgument='<%# Container.DisplayIndex %>' Text='<%# Eval("Description") %>'></asp:LinkButton>
                                    </p>
                                </div>
                            </ItemTemplate>
                        </asp:ListView>
                    </div>
                </div>
            </div>
        </div>
 </div>
</section>
  





    </main>
</asp:Content>
