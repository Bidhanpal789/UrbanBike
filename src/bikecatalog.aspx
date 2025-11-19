<%@ Page Language="C#" AutoEventWireup="true" CodeFile="bikecatalog.aspx.cs" Inherits="src_bikecatalog" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
      <style>
        :root {
            --primary: #4361ee;
            --primary-light: #e0e7ff;
            --success: #10b981;
        }
        
        .bike-card {
            transition: transform 0.3s, box-shadow 0.3s;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 20px;
            border: none;
        }
        
        .bike-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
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
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
        }
        
        .bike-price {
            font-weight: bold;
            color: var(--primary);
            font-size: 1.2rem;
        }
        
        .bike-rating {
            color: #ffc107;
        }
        
        .filter-section {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
        }
        
        .filter-header {
            border-bottom: 1px solid #dee2e6;
            padding-bottom: 10px;
            margin-bottom: 15px;
        }
        
        .form-check-input:checked {
            background-color: var(--primary);
            border-color: var(--primary);
        }
        
        .btn-primary {
            background-color: var(--primary);
            border-color: var(--primary);
        }
        
        .btn-primary:hover {
            background-color: #3a56d4;
            border-color: #3a56d4;
        }
        
        .no-results {
            display: none;
            text-align: center;
            padding: 50px 0;
        }
        
        .badge-availability {
            position: absolute;
            top: 10px;
            left: 10px;
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
          <div class="container py-5">
            <div class="row mb-4">
                <div class="col-12">
                    <h1 class="text-center mb-3">Bike Rental Catalog</h1>
                    <p class="text-center text-muted">Find your perfect ride for your next adventure</p>
                </div>
            </div>
            
            <div class="row">
                <!-- Filters Column -->
                <div class="col-lg-3">
                    <div class="filter-section sticky-top" style="top: 20px;">
                        <div class="filter-header">
                            <h5>Filters</h5>
                        </div>
                        
                        <!-- Bike Type Filter -->
                        <div class="mb-4">
                            <h6 class="mb-3">Bike Type</h6>
                            <div class="form-check mb-2">
                                <asp:CheckBox ID="cbMountainBike" runat="server" CssClass="form-check-input bike-type-filter" value="mountain" />
                                <label class="form-check-label" for="<%= cbMountainBike.ClientID %>">
                                    Mountain Bike
                                </label>
                            </div>
                            <div class="form-check mb-2">
                                <asp:CheckBox ID="cbRoadBike" runat="server" CssClass="form-check-input bike-type-filter" value="road" />
                                <label class="form-check-label" for="<%= cbRoadBike.ClientID %>">
                                    Road Bike
                                </label>
                            </div>
                            <div class="form-check mb-2">
                                <asp:CheckBox ID="cbHybridBike" runat="server" CssClass="form-check-input bike-type-filter" value="hybrid" />
                                <label class="form-check-label" for="<%= cbHybridBike.ClientID %>">
                                    Hybrid Bike
                                </label>
                            </div>
                            <div class="form-check mb-2">
                                <asp:CheckBox ID="cbElectricBike" runat="server" CssClass="form-check-input bike-type-filter" value="electric" />
                                <label class="form-check-label" for="<%= cbElectricBike.ClientID %>">
                                    Electric Bike
                                </label>
                            </div>
                        </div>
                        
                        <!-- Price Range Filter -->
                        <div class="mb-4">
                            <h6 class="mb-3">Price Range</h6>
                            <div class="d-flex justify-content-between mb-2">
                                <span id="price-min-value">$10</span>
                                <span id="price-max-value">$100</span>
                            </div>
                            <asp:TextBox ID="priceRange" runat="server" TextMode="Range" CssClass="form-range" min="10" max="100" step="5" value="100"></asp:TextBox>
                        </div>
                        
                        <!-- Availability Filter -->
                        <div class="mb-4">
                            <h6 class="mb-3">Availability</h6>
                            <div class="form-check mb-2">
                                <asp:RadioButton ID="rbAvailabilityAll" runat="server" CssClass="form-check-input availability-filter" GroupName="availability" value="all" Checked="true" />
                                <label class="form-check-label" for="<%= rbAvailabilityAll.ClientID %>">
                                    Show All
                                </label>
                            </div>
                            <div class="form-check mb-2">
                                <asp:RadioButton ID="rbAvailabilityAvailable" runat="server" CssClass="form-check-input availability-filter" GroupName="availability" value="available" />
                                <label class="form-check-label" for="<%= rbAvailabilityAvailable.ClientID %>">
                                    Available Now
                                </label>
                            </div>
                        </div>
                        
                        <!-- Reset Filters Button -->
                        <asp:Button ID="btnResetFilters" runat="server" CssClass="btn btn-outline-secondary w-100" Text="Reset Filters" OnClientClick="resetFilters(); return false;">
<%--                            <i class="fas fa-sync-alt me-2"></i>--%>
                        </asp:Button>
                    </div>
                </div>
                
                <!-- Bike Listings Column -->
                <div class="col-lg-9">
                    <!-- Search Bar -->
                    <div class="input-group mb-4">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search bikes..."></asp:TextBox>
                        <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClientClick="filterBikes(); return false;">
<%--                            <i class="fas fa-search"></i>--%>
                        </asp:Button>
                    </div>
                    
                    <!-- Sorting Options -->
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div class="text-muted">
                            <asp:Literal ID="litBikeCount" runat="server" Text="12"></asp:Literal> bikes available
                        </div>
                        <div class="dropdown">
                            <asp:LinkButton ID="btnSortDropdown" runat="server" CssClass="btn btn-outline-secondary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                                Sort by: Recommended
                            </asp:LinkButton>
                            <ul class="dropdown-menu" aria-labelledby="sortDropdown">
                                <li><asp:LinkButton ID="lnkSortRecommended" runat="server" CssClass="dropdown-item sort-option" data-sort="recommended" OnClientClick="sortBikes('recommended'); return false;">Recommended</asp:LinkButton></li>
                                <li><asp:LinkButton ID="lnkSortPriceLow" runat="server" CssClass="dropdown-item sort-option" data-sort="price-low" OnClientClick="sortBikes('price-low'); return false;">Price: Low to High</asp:LinkButton></li>
                                <li><asp:LinkButton ID="lnkSortPriceHigh" runat="server" CssClass="dropdown-item sort-option" data-sort="price-high" OnClientClick="sortBikes('price-high'); return false;">Price: High to Low</asp:LinkButton></li>
                                <li><asp:LinkButton ID="lnkSortRating" runat="server" CssClass="dropdown-item sort-option" data-sort="rating" OnClientClick="sortBikes('rating'); return false;">Highest Rated</asp:LinkButton></li>
                            </ul>
                        </div>
                    </div>
                    
                    <!-- Bike Listings -->
                    <asp:Repeater ID="rptBikes" runat="server">
                        <HeaderTemplate>
                            <div class="row" id="bikeListings">
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="col-md-6 col-lg-4 bike-card-container" data-type='<%# Eval("Type") %>' data-price='<%# Eval("Price") %>' data-available='<%# Eval("IsAvailable") %>' data-rating='<%# Eval("Rating") %>'>
                                <div class="card bike-card h-100">
                                    <div class="position-relative">
                                        <img src='<%# Eval("ImageUrl") %>' class="bike-img" alt='<%# Eval("Type") %> Bike'>
                                        <span class='badge <%# (bool)Eval("IsAvailable") ? "bg-success" : "bg-danger" %> badge-availability'><%# (bool)Eval("IsAvailable") ? "Available" : "Unavailable" %></span>
                                        <span class="bike-type"><%# Eval("Type") %></span>
                                    </div>
                                    <div class="card-body">
                                        <h5 class="card-title"><%# Eval("Name") %></h5>
                                        <p class="card-text"><%# Eval("Description") %></p>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div class="bike-price">$<%# Eval("Price") %>/day</div>
                                            <div class="bike-rating">
                                                <i class="fas fa-star"></i> <%# Eval("Rating") %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-footer bg-transparent border-top-0">
                                        <asp:Button ID="btnRent" runat="server" CssClass="btn btn-primary w-100" Text="Rent Now" 
                                            Enabled='<%# Eval("IsAvailable") %>' Visible='<%# Eval("IsAvailable") %>' 
                                            CommandArgument='<%# Eval("Id") %>' />
                                        <asp:Button ID="btnUnavailable" runat="server" CssClass="btn btn-secondary w-100" Text="Currently Rented" 
                                            Enabled="false" Visible='<%# !(bool)Eval("IsAvailable") %>' />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                        <FooterTemplate>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>
                    
                    <!-- No Results Message -->
                    <div class="no-results" id="noResults" runat="server" visible="false">
                        <i class="fas fa-bicycle fa-4x mb-3 text-muted"></i>
                        <h4>No bikes match your filters</h4>
                        <p class="text-muted">Try adjusting your search criteria</p>
                        <asp:Button ID="btnResetFiltersNoResults" runat="server" CssClass="btn btn-outline-primary mt-3" Text="Reset Filters" OnClientClick="resetFilters(); return false;" />
                    </div>
                    
                    <!-- Pagination -->
                    <nav aria-label="Bike pagination" class="mt-4" runat="server" id="paginationNav" visible="false">
                        <ul class="pagination justify-content-center">
                            <li class="page-item disabled">
                                <a class="page-link" href="#" tabindex="-1" aria-disabled="true">Previous</a>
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
            </div>
        </div>
    </form>
        <!-- Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function filterBikes() {
            const selectedTypes = [];
            document.querySelectorAll('.bike-type-filter:checked').forEach(el => {
                selectedTypes.push(el.value);
            });
            
            const maxPrice = parseInt(document.getElementById('<%= priceRange.ClientID %>').value);
            const availabilityFilter = document.querySelector('.availability-filter:checked').value;
            const searchTerm = document.getElementById('<%= txtSearch.ClientID %>').value.toLowerCase();
            
            let visibleCount = 0;
            
            document.querySelectorAll('.bike-card-container').forEach(card => {
                const type = card.getAttribute('data-type');
                const price = parseInt(card.getAttribute('data-price'));
                const available = card.getAttribute('data-available') === 'true';
                const title = card.querySelector('.card-title').textContent.toLowerCase();
                const description = card.querySelector('.card-text').textContent.toLowerCase();
                
                // Check if bike matches all filters
                const typeMatch = selectedTypes.length === 0 || selectedTypes.includes(type);
                const priceMatch = price <= maxPrice;
                const availabilityMatch = availabilityFilter === 'all' || 
                                        (availabilityFilter === 'available' && available);
                const searchMatch = searchTerm === '' || 
                                  title.includes(searchTerm) || 
                                  description.includes(searchTerm);
                
                if (typeMatch && priceMatch && availabilityMatch && searchMatch) {
                    card.style.display = 'block';
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            });
            
            // Update bike count
            document.getElementById('<%= litBikeCount.ClientID %>').textContent = visibleCount;
            
            // Show/hide no results message
            const noResults = document.getElementById('<%= noResults.ClientID %>');
            if (visibleCount === 0) {
                noResults.style.display = 'block';
            } else {
                noResults.style.display = 'none';
            }
        }
        
        function resetFilters() {
            document.querySelectorAll('.bike-type-filter').forEach(checkbox => {
                checkbox.checked = false;
            });
            document.getElementById('<%= rbAvailabilityAll.ClientID %>').checked = true;
            document.getElementById('<%= priceRange.ClientID %>').value = 100;
            document.getElementById('price-max-value').textContent = '$100';
            document.getElementById('<%= txtSearch.ClientID %>').value = '';
            filterBikes();
        }
        
        function sortBikes(sortBy) {
            const bikeContainer = document.getElementById('bikeListings');
            const bikes = Array.from(document.querySelectorAll('.bike-card-container'));
            
            bikes.sort((a, b) => {
                const aPrice = parseInt(a.getAttribute('data-price'));
                const bPrice = parseInt(b.getAttribute('data-price'));
                const aRating = parseFloat(a.getAttribute('data-rating'));
                const bRating = parseFloat(b.getAttribute('data-rating'));
                
                switch(sortBy) {
                    case 'price-low':
                        return aPrice - bPrice;
                    case 'price-high':
                        return bPrice - aPrice;
                    case 'rating':
                        return bRating - aRating;
                    default: // recommended
                        return 0; // keep original order
                }
            });
            
            // Re-append bikes in new order
            bikes.forEach(bike => {
                bikeContainer.appendChild(bike);
            });
            
            // Update sort dropdown text
            let sortText = 'Recommended';
            switch(sortBy) {
                case 'price-low':
                    sortText = 'Price: Low to High';
                    break;
                case 'price-high':
                    sortText = 'Price: High to Low';
                    break;
                case 'rating':
                    sortText = 'Highest Rated';
                    break;
            }
            document.getElementById('<%= btnSortDropdown.ClientID %>').textContent = 'Sort by: ' + sortText;
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            // Update price range display
            document.getElementById('<%= priceRange.ClientID %>').addEventListener('input', function() {
                document.getElementById('price-max-value').textContent = '$' + this.value;
                filterBikes();
            });
            
            // Initialize filters
            document.querySelectorAll('.bike-type-filter, .availability-filter').forEach(filter => {
                filter.addEventListener('change', filterBikes);
            });
            
            // Search functionality
            document.getElementById('<%= btnSearch.ClientID %>').addEventListener('click', filterBikes);
            document.getElementById('<%= txtSearch.ClientID %>').addEventListener('keyup', function(e) {
                if (e.key === 'Enter') {
                    filterBikes();
                }
            });
            
            // Initial filter to show all bikes
            filterBikes();
        });
    </script>
</body>
</html>
