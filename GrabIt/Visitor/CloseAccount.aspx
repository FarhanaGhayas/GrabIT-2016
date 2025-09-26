<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor/MasterPagePanel.Master" AutoEventWireup="true" CodeBehind="CloseAccount.aspx.cs" Inherits="GrabIt.Visitor.CloseAccount" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     
<div class="col-sm-9 page-content">
<div class="inner-box">
<h2 class="title-2"><i class="icon-cancel-circled "></i> Close account </h2>
<p>You are sure you want to close your account?</p>
<div> <label class="radio-inline">
<input type="radio" name="inlineRadioOptions" id="inlineRadio1" value="option1"> Yes
</label>
<label class="radio-inline">
<input type="radio" name="inlineRadioOptions" id="inlineRadio2" value="option2"> No
</label></div>
<br>
    <asp:Button ID="Button1" runat="server" Text="Close" OnClick="Button1_Click"  class="btn btn-primary"/>

</div> 
</div>
 


</asp:Content>
