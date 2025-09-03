<%@ Page Title="" Language="C#" MasterPageFile="~/Member/MasterPage.master" AutoEventWireup="true" CodeFile="Shop.aspx.cs" Inherits="User_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div class="page-body">
          <!-- Container-fluid starts-->
          <div class="container-fluid dashboard-default-sec">
           <div class="box-body">
             
               <div class="alert alert-danger dark alert-dismissible fade show" role="alert" id="danger"  runat="server"  visible="false">
         
          <p>  
              <asp:Label ID="lbdanger" runat="server" Text="There is  some thing wrong........."></asp:Label> </p>
                    <button class="btn-close" type="button" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
          <div class="alert alert-info dark alert-dismissible fade show" role="alert" id="info"  runat="server"  visible="false">
         
          <p>  
              <asp:Label ID="lbinfo" runat="server" Text="There is  some thing wrong........."></asp:Label> </p>
                    <button class="btn-close" type="button" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
               <div class="alert alert-warning dark alert-dismissible fade show" role="alert" id="warning"  runat="server"  visible="false">
         
          <p>  
              <asp:Label ID="lbwarning" runat="server" Text="There is  some thing wrong........."></asp:Label> </p>
                    <button class="btn-close" type="button" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
               <div class="alert alert-success dark alert-dismissible fade show" role="alert" id="sccess"  runat="server"  visible="false">
         
          <p>  
              <asp:Label ID="lbsuccess" runat="server" Text="There is  some thing wrong........."></asp:Label> </p>
                    <button class="btn-close" type="button" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
             
             
             
           </div>
                 <div class="alert alert-light  dark ">

                           
                                 <p class="page-title"><b>Products</b></p>
                       <div class="notification-box" style="text-align:right">
                          <a href="PurchaseHistory.aspx"><b>My Cart</b> <i class="fa fa-cart-plus text-danger  " ></i></a>
                           <span id="lbcart" runat="server" class="dot-animated"></span>

                       </div>
                      
                           
                            </div>
             <div class="row">
                  <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
      
         <ItemTemplate>
              <div class="col-xl-3 col-lg-6 col-sm-6 mb-4">
                            <div class="card shadow-lg border-0 rounded-4 overflow-hidden h-100">
                                <!-- Image Section -->
                                <div class="position-relative" style="height: 18rem;">
                                    <img class="w-100 h-100 object-fit-cover" src='<%#Eval("ImgUrl") %>' alt="Product Image">
                                    <%--<span class="badge bg-danger position-absolute top-0 start-0 m-2 px-3 py-2 fs-6">Sale</span>--%>
                                </div>

                                <!-- Body Section -->
                                <div class="card-body d-flex flex-column">
                                    <h6 class="fw-bold text-dark mb-2">
                                        <asp:Label ID="lbproduct" runat="server" Text='<%#Eval("Product") %>'></asp:Label>
                                    </h6>

                                    <!-- Prices -->
                                    <div class="d-flex justify-content-between mb-3">
                                        <div>
                                            <span class="d-block text-muted small">MRP: 
                        <b class="text-danger text-decoration-line-through">₹<asp:Label ID="lbmrp" runat="server" Text='<%#Eval("MRP") %>'></asp:Label></b>
                                            </span>
                                            <span class="d-block">Save: 
                        <b class="text-primary">₹<%#Eval("Discount") %></b>
                                            </span>
                                        </div>
                                        <div class="text-end">
                                            <span class="d-block">DP: 
                        <b class="text-success">₹<asp:Label ID="lbDP" runat="server" CssClass="fw-bold text-success" Text='<%#Eval("DP") %>'></asp:Label></b>
                                            </span>
                                            <span class="d-block">WP: 
                        <b>
                            <asp:Label ID="lbbv" runat="server" Text='<%#Eval("Soldrate") %>'></asp:Label></b>
                                            </span>
                                        </div>
                                    </div>

                                    <!-- Add to Cart Button -->
                                    <div class="mt-auto text-center">
                                        <asp:Button ID="Button1" runat="server" Text="+ Add To Cart" CssClass="btn btn-warning fw-bold w-100 rounded-pill" CommandArgument='<%#Eval("pid") %>' CommandName="Click" />
                                    </div>
                                </div>
                            </div>
                        </div>

                 <%--   <div class="col-xl-3 col-lg-6 col-sm-6">
                        <div class="card" style="border: 2px solid black;">
                            <div class="card-body">
                                <div class="new-arrival-product">
                                    <div class="new-arrivals-img-contnent" style="border: 2px solid red">
                                        <img class="img-fluid" src='<%#Eval("ImgUrl") %>' alt="">
                                    </div>
                                    <div class="new-arrival-content text-center mt-3">
                                        <h7><a href="#" class=" text-danger"><b><asp:Label ID="lbproduct" runat="server" Text='<%#Eval("Product") %>'></asp:Label>
                                          </b></a><br /></h7>
                                       
                                        <span class="price">MRP: <b class="text-danger text-decoration-line-through">₹<asp:Label ID="lbmrp"  runat="server" Text='<%#Eval("MRP") %>'></asp:Label></b></span><br />
                                        <span class="price">Save: <b class="text-primary">₹<%#Eval("Discount") %></b></span><br />
                                       
                                        <span class="price">DP: <b class="text-success ">₹<asp:Label ID="lbDP" runat="server"  CssClass="bold text-success " Text='<%#Eval("DP") %>'></asp:Label></b></span><br />
                                        <span class="price">SV: <b><asp:Label ID="lbbv" runat="server" Text='<%#Eval("Soldrate") %>'></asp:Label></b></span>
                                    </div>
                                    <br />
                                    <div class="p-0 text-center">
                                          <td> <asp:Button ID="Button1" runat="server" Text="+ Add To Cart" CssClass="btn btn-warning btn-sm" CommandArgument='<%#Eval("pid") %>' CommandName="Click" /> </td>
											</div>
                                </div>
                            </div>
                        </div>
                    </div>--%>
              </ItemTemplate>
      
    </asp:Repeater>
					</div>
					</div>
					</div>
		
</asp:Content>

