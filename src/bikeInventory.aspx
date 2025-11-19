<%@ Page Language="C#" AutoEventWireup="true" CodeFile="bikeInventory.aspx.cs" Inherits="src_bikeInventory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
     <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2ecc71;
            --dark-color: #2c3e50;
            --light-color: #ecf0f1;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }
        
        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color);
        }
        
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1485965120184-e220f721d03e');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 0;
            margin-bottom: 40px;
        }
        
        .filter-section {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .bike-card {
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            margin-bottom: 25px;
            height: 100%;
        }
        
        .bike-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }
        
        .bike-img {
            height: 200px;
            object-fit: cover;
            width: 100%;
        }
        
        .bike-type {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: var(--primary-color);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .bike-features {
            list-style: none;
            padding: 0;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }
        
        .bike-features li {
            background-color: var(--light-color);
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .price {
            font-weight: 700;
            color: var(--primary-color);
            font-size: 1.2rem;
        }
        
        .per-day {
            font-size: 0.8rem;
            color: #7f8c8d;
        }
        
        .availability-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .available {
            background-color: var(--secondary-color);
            color: white;
        }
        
        .unavailable {
            background-color: #e74c3c;
            color: white;
        }
        
        .rating {
            color: #f39c12;
            font-size: 14px;
        }
        
        .pagination .page-item.active .page-link {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .pagination .page-link {
            color: var(--primary-color);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
            border-color: #2980b9;
        }
        
        .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-outline-primary:hover {
            background-color: var(--primary-color);
            color: white;
        }
        
        @media (max-width: 768px) {
            .hero-section {
                padding: 60px 0;
            }
            
            .bike-card {
                margin-bottom: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
            <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
            <div class="container">
                <a class="navbar-brand" href="#">
                    <i class="fas fa-bicycle me-2"></i>BikeRent
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item">
                            <asp:HyperLink runat="server" CssClass="nav-link active" NavigateUrl="~/BikeInventory.aspx">Browse Bikes</asp:HyperLink>
                        </li>
                        <li class="nav-item">
                            <asp:HyperLink runat="server" CssClass="nav-link" NavigateUrl="#">Locations</asp:HyperLink>
                        </li>
                        <li class="nav-item">
                            <asp:HyperLink runat="server" CssClass="nav-link" NavigateUrl="#">Pricing</asp:HyperLink>
                        </li>
                        <li class="nav-item">
                            <asp:HyperLink runat="server" CssClass="nav-link" NavigateUrl="#">About</asp:HyperLink>
                        </li>
                    </ul>
                    <div class="d-flex">
                        <asp:HyperLink runat="server" CssClass="btn btn-outline-primary me-2" NavigateUrl="#">Login</asp:HyperLink>
                        <asp:HyperLink runat="server" CssClass="btn btn-primary" NavigateUrl="#">Sign Up</asp:HyperLink>
                    </div>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero-section text-center">
            <div class="container">
                <h1 class="display-4 fw-bold mb-4">Find Your Perfect Ride</h1>
                <p class="lead mb-5">Choose from our wide selection of high-quality bikes for your next adventure</p>
                <asp:HyperLink runat="server" CssClass="btn btn-primary btn-lg px-4" NavigateUrl="#bikes">Browse Bikes</asp:HyperLink>
            </div>
        </section>

        <!-- Main Content -->
        <div class="container mb-5" id="bikes">
            <!-- Filter Section -->
            <div class="filter-section">
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label for="ddlBikeType" class="form-label">Bike Type</label>
                        <asp:DropDownList ID="ddlBikeType" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Types" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Mountain Bike"></asp:ListItem>
                            <asp:ListItem Text="Road Bike"></asp:ListItem>
                            <asp:ListItem Text="Hybrid Bike"></asp:ListItem>
                            <asp:ListItem Text="Electric Bike"></asp:ListItem>
                            <asp:ListItem Text="City Bike"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label for="ddlPriceRange" class="form-label">Price Range</label>
                        <asp:DropDownList ID="ddlPriceRange" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Any Price" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Under ₹500/day"></asp:ListItem>
                            <asp:ListItem Text="₹500 - ₹1000/day"></asp:ListItem>
                            <asp:ListItem Text="₹1000 - ₹1500/day"></asp:ListItem>
                            <asp:ListItem Text="Over ₹1500/day"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label for="ddlLocation" class="form-label">Location</label>
                        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Locations" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Downtown"></asp:ListItem>
                            <asp:ListItem Text="Westside"></asp:ListItem>
                            <asp:ListItem Text="Eastside"></asp:ListItem>
                            <asp:ListItem Text="Northside"></asp:ListItem>
                            <asp:ListItem Text="Southside"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3 mb-3 d-flex align-items-end">
                        <asp:Button ID="btnApplyFilters" runat="server" Text="Apply Filters" 
                            CssClass="btn btn-primary w-100" />
                    </div>
                </div>
            </div>

            <!-- Bike Inventory -->
            <div class="row">
                <!-- Bike Cards will be populated from code-behind -->
                <asp:Repeater ID="rptBikes" runat="server">
                    <ItemTemplate>
                        <div class="col-lg-4 col-md-6">
                            <div class="bike-card">
                                <div class="position-relative">
                                    <asp:Image ID="imgBike" runat="server" CssClass="bike-img" />
                                    <asp:Label ID="lblAvailability" runat="server" CssClass="availability-badge"></asp:Label>
                                    <span class="bike-type"><%# Eval("BikeType") %></span>
                                </div>
                                <div class="p-3">
                                    <h4><%# Eval("Model") %></h4>
                                    <div class="rating mb-2">
                                        <asp:Literal ID="litRatingStars" runat="server"></asp:Literal>
                                        <span class="ms-1"><%# Eval("Rating") %> (<%# Eval("ReviewCount") %>)</span>
                                    </div>
                                    <p class="text-muted"><%# Eval("Description") %></p>
                                    <ul class="bike-features">
                                        <asp:Repeater ID="rptFeatures" runat="server" DataSource='<%# Eval("Features") %>'>
                                            <ItemTemplate>
                                                <li><%# Container.DataItem %></li>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </ul>
                                    <div class="d-flex justify-content-between align-items-center mt-3">
                                        <div>
                                            <span class="price">₹<%# Eval("Price") %></span>
                                            <span class="per-day">/day</span>
                                        </div>
                                        <asp:HyperLink ID="hlRentNow" runat="server" CssClass="btn btn-primary" NavigateUrl='<%# "~/RentBike.aspx?id=" + Eval("Id") %>'>Rent Now</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Pagination -->
            <nav aria-label="Bike pagination" class="mt-4">
                <ul class="pagination justify-content-center">
                    <li class="page-item disabled">
                        <a class="page-link" href="#" tabindex="-1">Previous</a>
                    </li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item">
                        <a class="page-link" href="#">Next</a>
                    </li>
                </ul>
            </nav>
        </div>

        <!-- Footer -->
        <footer class="bg-dark text-white py-5">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 mb-4">
                        <h5><i class="fas fa-bicycle me-2"></i>BikeRent</h5>
                        <p class="text-muted">Providing quality bike rentals since 2010. Explore your city on two wheels with our premium selection of bicycles.</p>
                    </div>
                    <div class="col-lg-2 col-md-6 mb-4">
                        <h5>Quick Links</h5>
                        <ul class="list-unstyled">
                            <li><asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">Home</asp:HyperLink></li>
                            <li><asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="~/BikeInventory.aspx">Bikes</asp:HyperLink></li>
                            <li><asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">Locations</asp:HyperLink></li>
                            <li><asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">Pricing</asp:HyperLink></li>
                            <li><asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">FAQ</asp:HyperLink></li>
                        </ul>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h5>Contact Us</h5>
                        <ul class="list-unstyled text-muted">
                            <li><i class="fas fa-map-marker-alt me-2"></i> 123 Bike Lane, Cycle City</li>
                            <li><i class="fas fa-phone me-2"></i> (123) 456-7890</li>
                            <li><i class="fas fa-envelope me-2"></i> info@bikerent.com</li>
                        </ul>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-4">
                        <h5>Follow Us</h5>
                        <div class="social-links">
                            <asp:HyperLink runat="server" CssClass="text-muted me-3" NavigateUrl="#"><i class="fab fa-facebook-f"></i></asp:HyperLink>
                            <asp:HyperLink runat="server" CssClass="text-muted me-3" NavigateUrl="#"><i class="fab fa-twitter"></i></asp:HyperLink>
                            <asp:HyperLink runat="server" CssClass="text-muted me-3" NavigateUrl="#"><i class="fab fa-instagram"></i></asp:HyperLink>
                            <asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#"><i class="fab fa-youtube"></i></asp:HyperLink>
                        </div>
                        <div class="mt-3">
                            <p class="text-muted small">Subscribe to our newsletter</p>
                            <div class="input-group">
                                <asp:TextBox ID="txtNewsletterEmail" runat="server" CssClass="form-control" placeholder="Your email" TextMode="Email"></asp:TextBox>
                                <asp:Button ID="btnSubscribe" runat="server" Text="Subscribe" CssClass="btn btn-primary" />
                            </div>
                        </div>
                    </div>
                </div>
                <hr class="my-4 bg-secondary">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start">
                        <p class="small text-muted mb-0">&copy; <%# DateTime.Now.Year %> BikeRent. All rights reserved.</p>
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        <p class="small text-muted mb-0">
                            <asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">Privacy Policy</asp:HyperLink> | 
                            <asp:HyperLink runat="server" CssClass="text-muted" NavigateUrl="#">Terms of Service</asp:HyperLink>
                        </p>
                    </div>
                </div>
            </div>
        </footer>
    </form>

        <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Client-side script for interactivity
        document.addEventListener('DOMContentLoaded', function() {
            // You could add filtering functionality here
            console.log('Bike rental page loaded');
        });
    </script>
</body>
</html>
