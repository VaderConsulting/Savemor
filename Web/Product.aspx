<%@ Page Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="Web.Product" %>

<asp:content id="Content1" contentplaceholderid="head" runat="server">
    <title>Product</title>
</asp:content>
<asp:content id="Content2" contentplaceholderid="body" runat="server">
    <div id="body">
        <%
            int ProductID = 0;
            string View = "";
            Database.Product ThisProduct = null;

            // Get CategoryID
            if (Request.QueryString.Keys.Count > 0)
            {
                ProductID = Convert.ToInt32(Request.QueryString.Get("ProductID"));
            }

            ThisProduct = Web.Helper.GetProduct(ProductID);
            View = Server.UrlDecode(Request.QueryString.Get("View"));
            
        %>
        <section class="content-wrapper main-content clear-fix">
            <table class="products">
                <tr class="productspagingbar">
                    <td class="productspagingbar" colspan="4">&nbsp;</td>
                    <td class="productsdropdownbox">
                        <select class="SelectionDropdownBox">
                            <option value="ViewAll" selected="selected">View All</option>
                            <option value="Condition">Condition</option>
                            <option value="BrandName">Brand name</option>
                            <option value="Category">Category</option>
                        </select>
                    </td>
                </tr>
                <tr class="greenbackground">
                    <td colspan="4" class="topborder4columns">&nbsp;</td>
                    <td rowspan="999" class="selectionlist">
                        <div class="selectionlist">
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                            Antioxidants<br />
                        </div>
                    </td>
                </tr>
                <tr>
                    <td class="productimage">
                        <img class="productmedium" src="<%=ThisProduct.Image%>" alt="<%=ThisProduct.Name%> image" title="<%=ThisProduct.Name + " image"%>" />
                    </td>
                    <td class="productinfo" colspan="3">
                        <table class="productdetails">
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td><span class="productnamelargegreen"><%=ThisProduct.Name%></span></td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>&nbsp;<!--Availability: In Stock--></td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td><span class="productprice">Our Price: $<%=ThisProduct.Price%> AU</span></td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>
                                    <span class="saveamount">
                                    <%if (ThisProduct.RecommendedPrice > 0 && ThisProduct.RecommendedPrice > ThisProduct.Price)
                                      {
                                          Response.Write("Save up to: $" + (ThisProduct.RecommendedPrice - ThisProduct.Price) + " AU<br/>");
                                      }
                                      else
                                      {
                                          Response.Write("&nbsp;<br/>");
                                      }
                                    %>
                                    </span></td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>Shipping: AU $8.95</td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>Delivery: In stock usually ships within 24 hours. 5 to 7 days if not in stock.</td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td class="productlargebuttons">
                                    <a href="related.aspx?ID=<%=ThisProduct.ID%>"><img src="Images/related_p.png" alt="Related Products" /></a>
                                    <a href="similar.aspx?ID=<%=ThisProduct.ID%>"><img src="Images/similar_p.png" alt="Similar Products" /></a>
                                    <a href="fulldetails.aspx?ID=<%=ThisProduct.ID%>"><img src="Images/more_i.png" alt="More Information" /></a>
                                    <a href="addCart?ID=<%=ThisProduct.ID%>"><img src="Images/add_c.png" alt="Add to Cart" /></a>
                                    <hr />
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>IMPORTANT INFORMATION</td>
                            </tr>
                            <tr>
                                <td style="width: 20px">&nbsp;</td>
                                <td>Disclaimers go here.</td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <%
                    // Determine the similar and related products
                    IEnumerable<Database.Product> RelatedOrSimilarProducts = Web.Helper.GetRelatedOrSimilarProducts(ThisProduct.ID, View);
                    
                %>
                <tr>
                    <td class="relatedsimilarproductsbar" colspan="2">Related or Similar Products</td>
                    <td class="productspagingbargreen" colspan="2">&nbsp;<!--Showing 999 products--></td>
                </tr>
                <tr class="greentopborder">
                    <%  
                        int i = 0;

                        if (RelatedOrSimilarProducts != null)
                        {
                            foreach (Database.Product p in RelatedOrSimilarProducts)
                            {
                                i++;

                                Response.Write("\n");
                                Response.Write("                        <td class='productimage'>" + "\n");
                                Response.Write("                            <a href='Product.aspx?ProductID=" + p.ID.ToString() + "'>" + "\n");
                                Response.Write("                                <img class='productmedium' src='" + p.Image + "' alt='" + p.Name.Replace("'", "`") + "' title='" + p.Name.Replace("'", "`") + "' />" + "\n");
                                Response.Write("                            </a>" + "\n");
                                Response.Write("                        </td>" + "\n");
                                if (i % 4 == 0)
                                {
                                    Response.Write("                    </tr>" + "\n");
                                    Response.Write("                    <tr>" + "\n");
                                }
                            }
                        }
                        else
                        {
                            Response.Write("                        <td class='productimage'>" + "\n");
                            Response.Write("                        No products found that match your search.");
                            Response.Write("                        </td>" + "\n");
                        } 
                    %>

                </tr>
                <!--<tr>
                    <td class="productinfo">
                        <span class="productname">BLACKMORES ALIVE! WOMEN&#39;S MULTIVITAMIN 120 TABLETS</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product A - long product name that should force the line to wrap</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount"></span>
                        <br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product C</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product D</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>
                <tr class="greentopborder">
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=5">
                            <img class="productmedium" src="Images/product/8054.jpg" alt="Product E image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=6">
                            <img class="productmedium" src="Images/product/1593.jpg" alt="Product F image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=7">
                            <img class="productmedium" src="Images/product/8055.jpg" alt="Product G image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=8">
                            <img class="productmedium" src="Images/product/252662.jpg" alt="Product H image" />
                        </a>
                    </td>

                </tr>
                <tr>
                    <td class="productinfo">
                        <span class="productname">Product E</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount">Save up to $7.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product F</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product G</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product H</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>
                <tr class="greentopborder">
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=9">
                            <img class="productmedium" src="Images/product/8054.jpg" alt="Product I - long product name that should force the line to wrap image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=10">
                            <img class="productmedium" src="Images/product/1593.jpg" alt="Product J image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=11">
                            <img class="productmedium" src="Images/product/8055.jpg" alt="Product K image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=12">
                            <img class="productmedium" src="Images/product/252662.jpg" alt="Product L image" />
                        </a>
                    </td>

                </tr>
                <tr>
                    <td class="productinfo">
                        <span class="productname">Product I - long product name that should force the line to wrap</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount"></span>
                        <br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product J</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product K</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product L</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>
                <tr class="greentopborder">
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=13">
                            <img class="productmedium" src="Images/product/8054.jpg" alt="Product M image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=14">
                            <img class="productmedium" src="Images/product/1593.jpg" alt="Product N image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=15">
                            <img class="productmedium" src="Images/product/8055.jpg" alt="Product O image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=16">
                            <img class="productmedium" src="Images/product/252662.jpg" alt="Product P image" />
                        </a>
                    </td>

                </tr>
                <tr>
                    <td class="productinfo">
                        <span class="productname">Product M</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount">Save up to $7.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product N</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product O</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product P</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>
                <tr class="greentopborder">
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=17">
                            <img class="productmedium" src="Images/product/8054.jpg" alt="Product Q image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=18">
                            <img class="productmedium" src="Images/product/1593.jpg" alt="Product R image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=19">
                            <img class="productmedium" src="Images/product/8055.jpg" alt="Product S image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=20">
                            <img class="productmedium" src="Images/product/252662.jpg" alt="Product T image" />
                        </a>
                    </td>

                </tr>
                <tr>
                    <td class="productinfo">
                        <span class="productname">Product Q</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount"></span>
                        <br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product R</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product S</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product T</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>
                <tr class="greentopborder">
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=21">
                            <img class="productmedium" src="Images/product/8054.jpg" alt="Product U image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=22">
                            <img class="productmedium" src="Images/product/1593.jpg" alt="Product V image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=23">
                            <img class="productmedium" src="Images/product/8055.jpg" alt="Product W image" />
                        </a>
                    </td>
                    <td class="productimage">
                        <a href="/Products/Product?ProductID=24">
                            <img class="productmedium" src="Images/product/252662.jpg" alt="Product X image" />
                        </a>
                    </td>

                </tr>
                <tr>
                    <td class="productinfo">
                        <span class="productname">Product U</span><br />
                        <span class="productprice">Our price: $1.00</span><br />
                        <span class="saveamount">Save up to $7.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product V</span><br />
                        <span class="productprice">Our price: $2.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product W</span><br />
                        <span class="productprice">Our price: $3.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>
                    <td class="productinfo">
                        <span class="productname">Product X</span><br />
                        <span class="productprice">Our price: $4.00</span><br />
                        <span class="saveamount">Save up to $2.00</span><br />

                    </td>

                </tr>-->

            </table>
        </section>
    </div>
</asp:content>
