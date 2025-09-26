<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPage.Master" AutoEventWireup="true" CodeBehind="CategoryDetails.aspx.cs" Inherits="GrabIt.Visitor.CategoryDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
<div class="main-container">
<div class="container">
<div class="row">
<div class="col-sm-3 page-sidebar">
<aside>
    <%-- all Categories --%>
<div class="inner-box">
<div class="categories-list  list-filter">
<h5 class="list-title"><strong><a href="#">All Categories</a></strong></h5>
<ul class=" list-unstyled">
    <asp:Repeater ID="rpr_categ" runat="server">
        <ItemTemplate>
            <li>
                <asp:LinkButton ID="lnk_byCat" class="title" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"cat_ID")%>' OnClick="lnk_byCat_Click"><%# DataBinder.Eval(Container.DataItem,"cat_Name")%></asp:LinkButton>
                <%--<a href="sub-category-sub-location.html"><span class="title">Electronics</span><span class="count">&nbsp;8626</span></a>--%>
             
            </li>
        </ItemTemplate>
    </asp:Repeater>
</ul>
</div>
 
<div class="locations-list  list-filter">
<h5 class="list-title"><strong><a href="#">Location</a></strong></h5>
       
<ul class="browse-list list-unstyled long-list">
    <asp:Repeater ID="rpr_country" runat="server">
        <ItemTemplate>
            <li>
                <asp:LinkButton ID="lnk_byCountry" class="title" runat="server" CommandArgument='<%# DataBinder.Eval(Container.DataItem,"city_ID")%>' OnClick="lnk_byCountry_Click"><%# DataBinder.Eval(Container.DataItem,"city_name")%></asp:LinkButton>
            </li>
        </ItemTemplate>
    </asp:Repeater>
<%--<li> <a href="sub-category-sub-location.html"> Atlanta </a></li>
<li> <a href="sub-category-sub-location.html"> Wichita </a></li>
<li> <a href="sub-category-sub-location.html"> Anchorage </a></li>
<li> <a href="sub-category-sub-location.html"> Dallas </a></li>
<li> <a href="sub-category-sub-location.html">New York </a></li>
<li> <a href="sub-category-sub-location.html"> Santa Ana/Anaheim </a></li>
<li> <a href="sub-category-sub-location.html"> Miami </a></li>
<li> <a href="sub-category-sub-location.html"> Virginia Beach </a></li>
<li> <a href="sub-category-sub-location.html"> San Diego </a></li>
<li> <a href="sub-category-sub-location.html"> Boston </a></li>
<li> <a href="sub-category-sub-location.html"> Houston </a></li>
<li> <a href="sub-category-sub-location.html">Salt Lake City </a></li>
<li> <a href="sub-category-sub-location.html"> Other Locations </a></li>--%>
</ul>
</div>
 
<div class="locations-list  list-filter">
<h5 class="list-title"><strong><a href="#">Price range</a></strong></h5>

<div class="form-group col-sm-4 no-padding">
    <asp:TextBox ID="minPrice" runat="server" placeholder="$ 2000" class="form-control"></asp:TextBox>

</div>
<div class="form-group col-sm-1 no-padding text-center"> - </div>
<div class="form-group col-sm-4 no-padding">
    <asp:TextBox ID="maxPrice" runat="server" placeholder="$ 3000" class="form-control"></asp:TextBox>

</div>
<div class="form-group col-sm-3 no-padding">
    <asp:Button ID="btn_productByPrice" runat="server" Text="GO" class="btn btn-default pull-right"  OnClick="btn_productByPrice_Click"/>

</div>
<div style="clear:both"></div>
</div>
 
<div class="locations-list  list-filter">
<h5 class="list-title"><strong><a href="#">Seller</a></strong></h5>
<ul class="browse-list list-unstyled long-list">
<li> <a href="sub-category-sub-location.html"><strong>All Ads</strong> <span class="count">228,705</span></a></li>
<li> <a href="sub-category-sub-location.html">Business <span class="count">28,705</span></a></li>
<li> <a href="sub-category-sub-location.html">Personal <span class="count">18,705</span></a></li>
</ul>
</div>
 
<div class="locations-list  list-filter">
<h5 class="list-title"><strong><a href="#">Condition</a></strong></h5>
<ul class="browse-list list-unstyled long-list">
<li> <asp:LinkButton ID="LinkButton1" runat="server">New<span class="count">228,705</span></asp:LinkButton></li>
   <li> <asp:LinkButton ID="LinkButton2" runat="server">Used <span class="count">28,705</span></asp:LinkButton></li>
  <li>  <asp:LinkButton ID="LinkButton3" runat="server">New</asp:LinkButton></li>
    <a href="sub-category-sub-location.html">New <span class="count">228,705</span></a></li>
<li> <a href="sub-category-sub-location.html">Used <span class="count">28,705</span></a></li>
<li> <a href="sub-category-sub-location.html">None </a></li>
</ul>
</div>
 
<div style="clear:both"></div>
</div>
 
</aside>
</div>
 
<div class="col-sm-9 page-content col-thin-left">

<div class="category-list">
<div class="tab-box ">
        <ul class="nav nav-tabs add-tabs" id="ajaxTabs" role="tablist">
            <li><a href="#allAds" data-url="ajax/1.html" role="tab" data-toggle="tab">All Ads <span class="badge">228,705</span></a></li>
        </ul>
        <div class="tab-filter">
            <select class="selectpicker" data-style="btn-select" data-width="auto">
            <option>Short by</option>
            <option>Price: Low to High</option>
            <option>Price: High to Low</option>
            </select>
        </div>

    <div class="col-lg-12 content-box ">
        <div class="row row-featured row-featured-category">
            <asp:Repeater ID="rpr_ads" runat="server">
                <ItemTemplate>
                    <div class="col-lg-2 col-md-3 col-sm-3 col-xs-4 f-category">
                        <a href='AdDetails.aspx?id=<%# DataBinder.Eval(Container.DataItem,"ad_ID") %>'> 
                            <asp:Image ID="Image1" runat="server" ImageUrl='<%#GetFirstImage(Convert.ToInt32(Eval("ad_ID"))) %>'  />
                        <h6> <%# DataBinder.Eval(Container.DataItem,"ad_ProductName") %> </h6> </a>
                  <%--<img src="images/category/car-2.jpg" class="img-responsive" alt="img">--%>   

                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
           
        </div>
    </div>
<%--
</div>
 
<div class="listing-filter">
<div class="pull-left col-xs-6">
<div class="breadcrumb-list"> <a href="#" class="current"> <span>All ads</span></a> in New York <a href="#selectRegion" id="dropdownMenu1" data-toggle="modal"> <span class="caret"></span> </a> </div>
</div>
<div class="pull-right col-xs-6 text-right listing-view-action"> <span class="list-view active"><i class="  icon-th"></i></span> <span class="compact-view"><i class=" icon-th-list  "></i></span> <span class="grid-view "><i class=" icon-th-large "></i></span> </div>
<div style="clear:both"></div>
</div>
 
<div class="adds-wrapper">
<div class="tab-content">
<div class="tab-pane active" id="allAds">Loading...</div>
<div class="tab-pane" id="businessAds"></div>
<div class="tab-pane" id="personalAds"></div>
</div>
</div>
 
<div class="tab-box  save-search-bar text-center"> <a href="#"> <i class=" icon-star-empty"></i> Save Search </a> </div>
</div>
<div class="pagination-bar text-center">
<ul class="pagination">
<li class="active"><a href="#">1</a></li>
<li><a href="#">2</a></li>
<li><a href="#">3</a></li>
<li><a href="#">4</a></li>
<li><a href="#">5</a></li>
<li><a href="#"> ...</a></li>
<li><a class="pagination-btn" href="#">Next &raquo;</a></li>
</ul>
</div>
 --%>
<div class="post-promo text-center">
<h2> Do you get anything for sell ? </h2>
<h5>Sell your products online FOR FREE. It's easier than you think !</h5>
<a href="AdPost.aspx" class="btn btn-lg btn-border btn-post btn-danger">Post your Ad </a></div>
 
</div>
 
</div>
</div>
</div>

 
  <%-- City Modal --%>
<div class="modal fade" id="selectRegion" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
<div class="modal-dialog">
<div class="modal-content">
<div class="modal-header">
<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">Close</span></button>
<h4 class="modal-title" id="exampleModalLabel"><i class=" icon-map"></i> Select your region </h4>
</div>



   
<div class="modal-body">
<div class="row">
<div class="col-sm-12">
<p>Popular cities in <strong>New York</strong>
</p>
<div style="clear:both"></div>
<div class="col-sm-6 no-padding">
<select class="form-control selecter  " id="region-state" name="region-state">
<option value="">All States/Provinces</option>
<option value="Alabama">Alabama</option>
<option value="Alaska">Alaska</option>
<option value="Arizona">Arizona</option>
<option value="Arkansas">Arkansas</option>
<option value="California">California</option>
<option value="Colorado">Colorado</option>
<option value="Connecticut">Connecticut</option>
<option value="Delaware">Delaware</option>
<option value="District of Columbia">District of Columbia</option>
<option value="Florida">Florida</option>
<option value="Georgia">Georgia</option>
<option value="Hawaii">Hawaii</option>
<option value="Idaho">Idaho</option>
<option value="Illinois">Illinois</option>
<option value="Indiana">Indiana</option>
<option value="Iowa">Iowa</option>
<option value="Kansas">Kansas</option>
<option value="Kentucky">Kentucky</option>
<option value="Louisiana">Louisiana</option>
<option value="Maine">Maine</option>
<option value="Maryland">Maryland</option>
<option value="Massachusetts">Massachusetts</option>
<option value="Michigan">Michigan</option>
<option value="Minnesota">Minnesota</option>
<option value="Mississippi">Mississippi</option>
<option value="Missouri">Missouri</option>
<option value="Montana">Montana</option>
<option value="Nebraska">Nebraska</option>
<option value="Nevada">Nevada</option>
<option value="New Hampshire">New Hampshire</option>
<option value="New Jersey">New Jersey</option>
<option value="New Mexico">New Mexico</option>
<option selected value="New York">New York</option>
<option value="North Carolina">North Carolina</option>
<option value="North Dakota">North Dakota</option>
<option value="Ohio">Ohio</option>
<option value="Oklahoma">Oklahoma</option>
<option value="Oregon">Oregon</option>
<option value="Pennsylvania">Pennsylvania</option>
<option value="Rhode Island">Rhode Island</option>
<option value="South Carolina">South Carolina</option>
<option value="South Dakota">South Dakota</option>
<option value="Tennessee">Tennessee</option>
<option value="Texas">Texas</option>
<option value="Utah">Utah</option>
<option value="Vermont">Vermont</option>
<option value="Virgin Islands">Virgin Islands</option>
<option value="Virginia">Virginia</option>
<option value="Washington">Washington</option>
<option value="West Virginia">West Virginia</option>
<option value="Wisconsin">Wisconsin</option>
<option value="Wyoming">Wyoming</option>
</select>
</div>
<div style="clear:both"></div>
<hr class="hr-thin">
</div>
<div class="col-md-4">
<ul class="list-link list-unstyled">
<li> <a href="#" title="">All Cities</a> </li>
<li> <a href="#" title="Albany">Albany</a> </li>
<li> <a href="#" title="Altamont">Altamont</a> </li>
<li> <a href="#" title="Amagansett">Amagansett</a> </li>
<li> <a href="#" title="Amawalk">Amawalk</a> </li>
<li> <a href="#" title="Bellport">Bellport</a> </li>
<li> <a href="#" title="Centereach">Centereach</a> </li>
<li> <a href="#" title="Chappaqua">Chappaqua</a> </li>
<li> <a href="#" title="East Elmhurst">East Elmhurst</a> </li>
<li> <a href="#" title="East Greenbush">East Greenbush</a> </li>
<li> <a href="#" title="East Meadow">East Meadow</a> </li>
</ul>
</div>
<div class="col-md-4">
<ul class="list-link list-unstyled">
<li> <a href="#" title="Elmont">Elmont</a> </li>
<li> <a href="#" title="Elmsford">Elmsford</a> </li>
<li> <a href="#" title="Farmingville">Farmingville</a> </li>
<li> <a href="#" title="Floral Park">Floral Park</a> </li>
<li> <a href="#" title="Flushing">Flushing</a> </li>
<li> <a href="#" title="Fonda">Fonda</a> </li>
<li> <a href="#" title="Freeport">Freeport</a> </li>
<li> <a href="#" title="Fresh Meadows">Fresh Meadows</a> </li>
<li> <a href="#" title="Fultonville">Fultonville</a> </li>
<li> <a href="#" title="Gansevoort">Gansevoort</a> </li>
<li> <a href="#" title="Garden City">Garden City</a> </li>
</ul>
</div>
<div class="col-md-4">
<ul class="list-link list-unstyled">
<li> <a href="#" title="Oceanside">Oceanside</a> </li>
<li> <a href="#" title="Orangeburg">Orangeburg</a> </li>
<li> <a href="#" title="Orient">Orient</a> </li>
<li> <a href="#" title="Ozone Park">Ozone Park</a> </li>
<li> <a href="#" title="Palatine Bridge">Palatine Bridge</a> </li>
<li> <a href="#" title="Patterson">Patterson</a> </li>
<li> <a href="#" title="Pearl River">Pearl River</a> </li>
<li> <a href="#" title="Peekskill">Peekskill</a> </li>
<li> <a href="#" title="Pelham">Pelham</a> </li>
<li> <a href="#" title="Penn Yan">Penn Yan</a> </li>
<li> <a href="#" title="Peru">Peru</a> </li>
</ul>
</div>
</div>
</div>
</div>
</div>
</div>
 
 </div>
    </div>
</asp:Content>
