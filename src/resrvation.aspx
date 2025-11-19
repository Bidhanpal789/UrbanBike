<%@ Page Language="C#" AutoEventWireup="true" CodeFile="resrvation.aspx.cs" Inherits="src_resrvation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
       <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

       <style>
        .hover-shadow:hover {
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15) !important;
            transition: box-shadow 0.3s ease;
        }
        .bike-image {
            height: 200px;
            object-fit: cover;
        }
        .sticky-top {
            z-index: 100;
        }
        .nav-pills .nav-link.active {
            background-color: #0d6efd;
        }
        .nav-pills .nav-link.disabled {
            color: #6c757d;
        }
        .card-header {
            border-radius: 0.375rem 0.375rem 0 0 !important;
        }
        .invalid-feedback {
            display: block;
            color: #dc3545;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
                 <main class="container my-4">
            <!-- Progress Indicator -->
            <div class="row mb-4">
                <div class="col-12">
                    <ul class="nav nav-pills nav-justified">
                        <li class="nav-item">
                            <a class="nav-link active" href="#">
                                <i class="fas fa-bicycle me-2"></i>Select Bike
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link disabled" href="#">
                                <i class="far fa-calendar-check me-2"></i>Reservation Details
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link disabled" href="#">
                                <i class="fas fa-credit-card me-2"></i>Payment
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link disabled" href="#">
                                <i class="fas fa-check-circle me-2"></i>Confirmation
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <div class="row g-4">
                <!-- Bike Selection Column -->
                <div class="col-lg-8">
                    <div class="card shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <div class="d-flex justify-content-between align-items-center">
                                <h4 class="mb-0"><i class="fas fa-bicycle me-2"></i>Available Bikes</h4>
                                <div class="d-flex gap-2">
                                    <button class="btn btn-sm btn-outline-light" data-bs-toggle="modal" data-bs-target="#filterModal">
                                        <i class="fas fa-filter me-1"></i>Filters
                                    </button>
                                    <button class="btn btn-sm btn-outline-light" id="btnMapView">
                                        <i class="fas fa-map-marked-alt me-1"></i>Map View
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="card-body">
                            <!-- Bike List -->
                            <div class="row row-cols-1 row-cols-md-2 g-4" id="bikeList">
                                <!-- Sample Bike Item 1 -->
                                <div class="col">
                                    <div class="card h-100 border-0 shadow-sm hover-shadow">
                                        <div class="position-relative">
                                            <img src="https://via.placeholder.com/300x200?text=Mountain+Bike" class="card-img-top bike-image" alt="Mountain Bike">
                                            <span class="badge bg-success position-absolute top-0 end-0 m-2">
                                                ₹250/hour
                                            </span>
                                            <div class="position-absolute bottom-0 start-0 m-2">
                                                <span class="badge bg-info">
                                                    <i class="fas fa-map-marker-alt me-1"></i> Downtown
                                                </span>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <h5 class="card-title">Mountain Pro X1</h5>
                                            <p class="card-text text-muted">Mountain Bike</p>
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <div>
                                                    <i class="fas fa-star text-warning"></i>
                                                    <span class="ms-1">4.5</span>
                                                    <small class="text-muted">(24 reviews)</small>
                                                </div>
                                                <span class="badge bg-success">
                                                    Available
                                                </span>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-white border-0">
                                            <button class="btn btn-primary w-100">Select Bike</button>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Sample Bike Item 2 -->
                                <div class="col">
                                    <div class="card h-100 border-0 shadow-sm hover-shadow">
                                        <div class="position-relative">
                                            <img src="https://via.placeholder.com/300x200?text=Road+Bike" class="card-img-top bike-image" alt="Road Bike">
                                            <span class="badge bg-success position-absolute top-0 end-0 m-2">
                                                ₹300/hour
                                            </span>
                                            <div class="position-absolute bottom-0 start-0 m-2">
                                                <span class="badge bg-info">
                                                    <i class="fas fa-map-marker-alt me-1"></i> Uptown
                                                </span>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <h5 class="card-title">Roadster 5000</h5>
                                            <p class="card-text text-muted">Road Bike</p>
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <div>
                                                    <i class="fas fa-star text-warning"></i>
                                                    <span class="ms-1">4.8</span>
                                                    <small class="text-muted">(36 reviews)</small>
                                                </div>
                                                <span class="badge bg-success">
                                                    Available
                                                </span>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-white border-0">
                                            <button class="btn btn-primary w-100">Select Bike</button>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- No Results Message -->
                            <div id="pnlNoResults" class="text-center py-5" style="display: none;">
                                <div class="mb-4">
                                    <i class="fas fa-bicycle fa-4x text-muted"></i>
                                </div>
                                <h4 class="mb-3">No bikes available matching your criteria</h4>
                                <p class="text-muted mb-4">Try adjusting your filters or check back later</p>
                                <button class="btn btn-outline-primary" onclick="resetFilters()">
                                    <i class="fas fa-redo me-2"></i>Reset Filters
                                </button>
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
                    </div>
                </div>

                <!-- Reservation Summary Column -->
                <div class="col-lg-4">
                    <div class="card shadow-sm sticky-top" style="top: 20px;">
                        <div class="card-header bg-primary text-white">
                            <h4 class="mb-0"><i class="far fa-calendar-alt me-2"></i>Your Reservation</h4>
                        </div>
                        <div class="card-body">
                            <div id="pnlNoSelection">
                                <div class="text-center py-4">
                                    <div class="mb-3">
                                        <i class="fas fa-mouse-pointer fa-3x text-muted"></i>
                                    </div>
                                    <h5>Select a bike to continue</h5>
                                    <p class="text-muted">Choose from our available bikes to start your reservation</p>
                                </div>
                            </div>

                            <div id="pnlReservationForm" style="display: none;">
                                <div class="text-center mb-4">
                                    <img id="selectedBikeImage" src="" class="img-fluid rounded-3 mb-3" style="max-height: 150px;">
                                    <h5 id="selectedBikeModel" class="mb-1"></h5>
                                    <p id="selectedBikeType" class="text-muted small"></p>
                                    <div class="d-flex justify-content-center gap-3">
                                        <span class="badge bg-success">
                                            <i class="fas fa-tag me-1"></i> ₹<span id="selectedBikeRate"></span>/hour
                                        </span>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">Pickup Date & Time</label>
                                    <div class="input-group">
                                        <input type="datetime-local" id="txtPickupDate" class="form-control">
                                        <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                    </div>
                                    <div class="invalid-feedback d-block" id="pickupDateError" style="display: none;">Required</div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label">Return Date & Time</label>
                                    <div class="input-group">
                                        <input type="datetime-local" id="txtReturnDate" class="form-control">
                                        <span class="input-group-text"><i class="far fa-calendar-alt"></i></span>
                                    </div>
                                    <div class="invalid-feedback d-block" id="returnDateError" style="display: none;">Required</div>
                                    <div class="invalid-feedback d-block" id="returnDateCompareError" style="display: none;">Return must be after pickup</div>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label">Pickup Location</label>
                                    <select id="ddlPickupLocation" class="form-select">
                                        <option value="">Select location</option>
                                        <option value="1">Downtown Station</option>
                                        <option value="2">Uptown Plaza</option>
                                        <option value="3">Central Park</option>
                                    </select>
                                </div>

                                <div class="card border-0 bg-light mb-4">
                                    <div class="card-body p-3">
                                        <h6 class="card-title text-muted mb-3">Price Summary</h6>
                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Duration:</span>
                                            <span id="lblDuration" class="fw-bold">0 hours</span>
                                        </div>
                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Hourly Rate:</span>
                                            <span id="lblHourlyRate">₹0.00/hour</span>
                                        </div>
                                        <hr class="my-2">
                                        <div class="d-flex justify-content-between fw-bold">
                                            <span>Estimated Total:</span>
                                            <span id="lblEstimatedTotal" class="text-primary">₹0.00</span>
                                        </div>
                                    </div>
                                </div>

                                <button id="btnContinue" class="btn btn-primary w-100 py-2">Continue to Payment</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Filter Modal -->
        <div class="modal fade" id="filterModal" tabindex="-1" aria-labelledby="filterModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="filterModalLabel">Filter Bikes</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Bike Type</label>
                            <select id="ddlBikeType" class="form-select">
                                <option value="0">All Types</option>
                                <option value="1">Mountain Bike</option>
                                <option value="2">Road Bike</option>
                                <option value="3">Electric Bike</option>
                                <option value="4">Hybrid Bike</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Location</label>
                            <select id="ddlLocation" class="form-select">
                                <option value="">All Locations</option>
                                <option value="1">Downtown</option>
                                <option value="2">Uptown</option>
                                <option value="3">Midtown</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Price Range</label>
                            <div class="row g-2">
                                <div class="col">
                                    <input type="number" id="txtMinPrice" class="form-control" placeholder="Min">
                                </div>
                                <div class="col-auto align-self-center">
                                    <span class="text-muted">to</span>
                                </div>
                                <div class="col">
                                    <input type="number" id="txtMaxPrice" class="form-control" placeholder="Max">
                                </div>
                            </div>
                        </div>
                        <div class="form-check mb-3">
                            <input type="checkbox" id="cbAvailableOnly" class="form-check-input" checked>
                            <label class="form-check-label" for="cbAvailableOnly">
                                Show available bikes only
                            </label>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" id="btnApplyFilters" class="btn btn-primary">Apply Filters</button>
                    </div>
                </div>
            </div>
        </div>
        </div>
        
    </form>

    
    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Sample JavaScript for basic functionality
        document.addEventListener('DOMContentLoaded', function() {
            // Select bike buttons
            const selectBtns = document.querySelectorAll('.card-footer .btn');
            selectBtns.forEach(btn => {
                btn.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    // Get bike details from the card
                    const card = this.closest('.card');
                    const bikeImage = card.querySelector('.bike-image').src;
                    const bikeModel = card.querySelector('.card-title').textContent;
                    const bikeType = card.querySelector('.card-text').textContent;
                    const bikeRate = card.querySelector('.badge.bg-success').textContent.match(/\d+/)[0];
                    
                    // Update reservation panel
                    document.getElementById('selectedBikeImage').src = bikeImage;
                    document.getElementById('selectedBikeModel').textContent = bikeModel;
                    document.getElementById('selectedBikeType').textContent = bikeType;
                    document.getElementById('selectedBikeRate').textContent = bikeRate;
                    document.getElementById('lblHourlyRate').textContent = '₹' + bikeRate + '/hour';
                    
                    // Show reservation form
                    document.getElementById('pnlNoSelection').style.display = 'none';
                    document.getElementById('pnlReservationForm').style.display = 'block';
                    
                    // Scroll to reservation panel on mobile
                    if (window.innerWidth < 992) {
                        document.querySelector('.col-lg-4').scrollIntoView({ behavior: 'smooth' });
                    }
                });
            });
            
            // Date validation
            const pickupDate = document.getElementById('txtPickupDate');
            const returnDate = document.getElementById('txtReturnDate');
            
            pickupDate.addEventListener('change', validateDates);
            returnDate.addEventListener('change', validateDates);
            
            function validateDates() {
                const pickupError = document.getElementById('pickupDateError');
                const returnError = document.getElementById('returnDateError');
                const compareError = document.getElementById('returnDateCompareError');
                
                // Reset errors
                pickupError.style.display = 'none';
                returnError.style.display = 'none';
                compareError.style.display = 'none';
                
                // Validate pickup date
                if (!pickupDate.value) {
                    pickupError.style.display = 'block';
                    return;
                }
                
                // Validate return date
                if (!returnDate.value) {
                    returnError.style.display = 'block';
                    return;
                }
                
                // Compare dates
                const pickup = new Date(pickupDate.value);
                const returnD = new Date(returnDate.value);
                
                if (returnD <= pickup) {
                    compareError.style.display = 'block';
                    return;
                }
                
                // Calculate duration and price if valid
                calculatePrice();
            }
            
            function calculatePrice() {
                if (!pickupDate.value || !returnDate.value) return;
                
                const pickup = new Date(pickupDate.value);+
                const returnD = new Date(returnDate.value);
                
                if (returnD <= pickup) return;
                
                const durationHours = Math.ceil((returnD - pickup) / (1000 * 60 * 60));
                const rate = document.getElementById('selectedBikeRate')?.textContent || 0;
                const total = durationHours * rate;
                
                document.getElementById('lblDuration').textContent = durationHours + ' hours';
                document.getElementById('lblEstimatedTotal').textContent = '₹' + total.toFixed(2);
            }
            
            // Filter button
            document.getElementById('btnApplyFilters').addEventListener('click', function() {
                // In a real app, this would filter the bike list
                const modal = bootstrap.Modal.getInstance(document.getElementById('filterModal'));
                modal.hide();
                alert('Filters applied! (This is a demo)');
            });
            
            function resetFilters() {
                // Reset filter controls
                document.getElementById('ddlBikeType').value = '0';
                document.getElementById('ddlLocation').value = '';
                document.getElementById('txtMinPrice').value = '';
                document.getElementById('txtMaxPrice').value = '';
                document.getElementById('cbAvailableOnly').checked = true;
                
                // Hide no results message
                document.getElementById('pnlNoResults').style.display = 'none';
            }
        });
    </script>
</body>
</html>
