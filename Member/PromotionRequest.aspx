<%@ Page Title="" Language="C#" MasterPageFile="~/Member/MasterPage.master" AutoEventWireup="true" CodeFile="PromotionRequest.aspx.cs" Inherits="User_WalletRecharge" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <!-- Danger Alert -->
    <div class="alert alert-danger alert-dismissible text-white bg-danger alert-label-icon fade show" id="danger" runat="server" visible="false" role="alert">
        <i class="ri-error-warning-line label-icon"></i><strong>
            <asp:Label ID="lbdanger" runat="server" Text="Something went Wrong !!! Please Try Again"></asp:Label></strong>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>

    <!-- Success Alert -->
    <div class="alert alert-success alert-dismissible text-white bg-success alert-label-icon fade show" id="success" runat="server" visible="false" role="alert">
        <i class="ri-error-warning-line label-icon"></i><strong>
            <asp:Label ID="lbsuccess" runat="server" Text="Something went Wrong !!! Please Try Again"></asp:Label></strong>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card-title-box d-sm-flex align-items-center justify-content-between">
                <h4 class="mb-sm-0">Promotion Requst</h4>
            </div>
        </div>
    </div>

    <input type="text" name="link" id="myInput" runat="server" value="" style="opacity: 0;">

    <div class="card" style="box-shadow: 5px 5px 15px 0px rgba(0,0,0,0.35);">
        <div class="card-body">
            <div class="form-horizontal">
                <div class="form-group row" style="text-align: right">
                    <a id="divkyc" runat="server" visible="false" href="KYCDOC.aspx"><span class="card-title text-danger"><b>KYC Update: </b></span><b>Click</b></a>
                </div>
                <!----form start---->

                <div class="col-lg-12">
                    <div class="form-group row align-items-center mb-3">
                        <label class="control-label col-lg-2">Member ID </label>
                        <div class="col-lg-10">
                            <asp:TextBox ReadOnly="true" ID="lbusername" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <hr />
                    <div class="form-group row align-items-center mb-3">
                        <label class="control-label  col-lg-2">Mobile Number<span class="text-danger">*</span></label>
                        <div class="col-lg-10">
                            <asp:TextBox ID="txtmobilenumber" runat="server" type="number" MaxLength="10" placeholder="Enter Mobile Number" CssClass=" form-control" required=""></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group row align-items-center mb-3">
                
                        <label class="control-label  col-lg-2">Name</label>
                        <div class="col-lg-10">
                            <asp:TextBox ID="txtname" runat="server" placeholder="Enter name" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>

                   
                  

                    <asp:HiddenField runat="server" ID="hndqr" />

                    <div class="form-group row align-items-center mb-3">
                        <label class="control-label  col-lg-2">Address</label>
                        <div class="col-lg-10">
                            <asp:TextBox ID="txtaddress" runat="server" placeholder="Enter Address" CssClass="form-control"></asp:TextBox>
                        </div>
               
                    </div>

                    <div class="form-group row align-items-center mb-3">
                        <label class="control-label col-lg-2">Upload Photo </label>
                        <div class="col-lg-6">
                            <asp:FileUpload ID="FileUpload1" runat="server" ClientIDMode="Static" onchange="this.form.submit()" />
                        </div>
                    </div>

                    <div class="form-group row align-items-center mb-3">
                        <div class="col-lg-8">
                            <asp:Image ID="Image1" runat="server" Height="50%" Width="50%" />
                            <input type="hidden" runat="server" id="hndurl" />
                            <input type="hidden" runat="server" id="hndID" />
                        </div>
                    </div>

                    <div class="form-group row align-items-center mb-3">
                        <div class="col-lg-12">
                            <center>
                                <asp:Button ID="bntsubmit" OnClick="bntsubmit_Click" OnClientClick="return Processclick();" runat="server" Text="Submit" Width="300px" CssClass=" btn btn-success btn-flat btn-lg" />

                                <%--<asp:Button ID="btncencel" runat="server" OnClick="btncencel_Click" Text="Cancel" Width="200px" CssClass="btn  btn-danger btn-lg btn-flat"  />--%>  
                                
                            </center>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

            <script src="https://common.olemiss.edu/_js/sweet-alert/sweet-alert.min.js"></script>
<link rel="stylesheet" type="text/css" href="https://common.olemiss.edu/_js/sweet-alert/sweet-alert.css">
        <script>

            function Processclick() {
                swal({
                    title: "Processing.......!",
                    text: "Note: Do Not press back or close the app? It will close in few seconds.",
                    imageUrl: "../SoftImg/refresh.gif",
                    timer: 2000000,
                    showConfirmButton: false
                });
            }
            function Successclick() {
                swal("Successfully!", "You clicked the button!", "success")
            }
        </script>
</asp:Content>
