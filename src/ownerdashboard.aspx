<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ownerdashboard.aspx.cs" Inherits="src_ownerdashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Owner Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        .sidebar {
            height: 100vh;
            position: sticky;
            top: 0;
        }

        .nav-link.active {
            font-weight: 600;
            background-color: rgba(13, 110, 253, 0.1);
            border-left: 3px solid #0d6efd;
        }

        .stat-card {
            transition: transform 0.2s;
        }

            .stat-card:hover {
                transform: translateY(-5px);
            }

        .bike-img-thumb {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
        }

        .tab-content {
            padding-top: 15px;
        }
        /* .center-box {
            width: 300px;
            height: 200px;
            background-color: #4CAF50;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }*/
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar -->
                <div class="col-md-3 col-lg-2 d-md-block bg-light sidebar">
                    <div class="text-center my-4">
                        <asp:Image ID="imgProfile" runat="server" ImageUrl="https://via.placeholder.com/100" CssClass="rounded-circle mb-2" AlternateText="Profile" />
                        <h5>
                            <asp:Label ID="lblOwnerName" runat="server" Text="John's Bike Rentals"></asp:Label></h5>
                        <p class="text-muted">
                            <i class="fas fa-map-marker-alt"></i>
                            <asp:Label ID="lblLocation" runat="server" Text="New York"></asp:Label>
                        </p>
                    </div>

                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a href="#dashboard" class="nav-link active" data-tab="dashboard">
                                <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="#bikes" class="nav-link" data-tab="bikes">
                                <i class="fas fa-bicycle me-2"></i>My Bikes
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="#bookings" class="nav-link" data-tab="bookings">
                                <i class="fas fa-calendar-check me-2"></i>Bookings
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="#earnings" class="nav-link" data-tab="earnings">
                                <i class="fas fa-wallet me-2"></i>Earnings
                            </a>
                        </li>
                    </ul>


                    <div class="mt-auto p-3">
                        <a href="../src/bikereg.aspx" class="btn btn-primary w-100">
                            <i class="fas fa-plus me-2"></i>Add Bike
                        </a>
                    </div>




                </div>

                <!-- Main Content -->
                <div class="col-md-9 col-lg-10 ms-sm-auto px-md-4 py-4">
                    <!-- Dashboard Tab -->
                    <div id="dashboard" class="tab-content">
                        <h2 class="mb-4"><i class="fas fa-tachometer-alt me-2"></i>Dashboard Overview</h2>

                        <!-- Stats Cards -->
                        <div class="row g-4 mb-4">
                            <div class="col-md-4">
                                <div class="card stat-card border-primary">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between">
                                            <div>
                                                <h6 class="text-muted">Available Bikes</h6>
                                                <h3>
                                                    <asp:Label ID="lblAvailableBikes" runat="server" Text="5"></asp:Label></h3>
                                            </div>
                                            <div class="bg-primary bg-opacity-10 p-3 rounded">
                                                <i class="fas fa-bicycle text-primary fa-2x"></i>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card stat-card border-success">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between">
                                            <div>
                                                <h6 class="text-muted">Active Bookings</h6>
                                                <h3>
                                                    <asp:Label ID="lblActiveBookings" runat="server" Text="12"></asp:Label></h3>
                                            </div>
                                            <div class="bg-success bg-opacity-10 p-3 rounded">
                                                <i class="fas fa-calendar-check text-success fa-2x"></i>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card stat-card border-warning">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between">
                                            <div>
                                                <h6 class="text-muted">Pending Requests</h6>
                                                <h3>
                                                    <asp:Label ID="lblPendingRequests" runat="server" Text="3"></asp:Label></h3>
                                            </div>
                                            <div class="bg-warning bg-opacity-10 p-3 rounded">
                                                <i class="fas fa-clock text-warning fa-2x"></i>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Recent Activity -->
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-history me-2"></i>Recent Activity</h5>
                            </div>
                            <div class="card-body">
                                <asp:Repeater ID="rptRecentActivity" runat="server">
                                    <ItemTemplate>
                                        <a href="#" class="list-group-item list-group-item-action">
                                            <div class="d-flex w-100 justify-content-between">
                                                <h6 class="mb-1"><%# Eval("Title") %></h6>
                                                <small class="text-muted"><%# Eval("TimeAgo") %></small>
                                            </div>
                                            <p class="mb-1"><%# Eval("Description") %></p>
                                        </a>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                    <div class="row">

                        <!-- My Bikes Tab -->
                        <div id="bikes" class="tab-content" style="display: none;">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h2><i class="fas fa-bicycle me-2"></i>My Bikes</h2>

                                <div class="mt-auto p-3">
                                    <a href="../src/bikereg.aspx" class="btn btn-primary w-100">
                                        <i class="fas fa-plus me-2"></i>Add Bike
                                    </a>
                                </div>
                            </div>

                     <%--       <div class="center-box">
                                <div class="card mb-5">
                                    <img src="..." class="aling-items-center" alt="..."/>
                                    <div class="card-body">
                                        <h5 class="card-title">Card title</h5>
                                        <p class="card-text">This is a wider card with supporting text below as a natural lead-in to additional content. This content is a little bit longer.</p>
                                        <p class="card-text"><small class="text-body-secondary">Last updated 3 mins ago</small></p>
                                    </div>
                                </div>
                            </div>
                        </div>--%>


                             <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addBikeModal">
                                <i class="fas fa-plus me-2"></i>Add Bike
                            </button>
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="gvBikes" runat="server" CssClass="table table-hover" AutoGenerateColumns="false" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Bike">
                                    <ItemTemplate>
                                        <div class="d-flex align-items-center">
                                            <asp:Image ID="imgBike" runat="server" ImageUrl='<%# Eval("ImageUrl") %>' CssClass="bike-img-thumb me-3" />
                                            <div>
                                                <h6 class="mb-0"><%# Eval("Model") %></h6>
                                                <small class="text-muted"><%# Eval("BikeId") %></small>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Type" HeaderText="Type" />
                                <asp:BoundField DataField="Rate" HeaderText="Rate" DataFormatString="{0:C}" />
                                <asp:BoundField DataField="Location" HeaderText="Location" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-outline-primary me-1" CommandArgument='<%# Eval("BikeId") %>'>
                                                <i class="fas fa-edit"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnToggle" runat="server" CssClass="btn btn-sm btn-outline-secondary" CommandArgument='<%# Eval("BikeId") %>'>
                                                <i class="fas fa-toggle-on"></i>
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No bikes found. Add your first bike to get started!</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>

        <!-- Bookings Tab -->
        <div id="bookings" class="tab-content" style="display: none;">
            <h2 class="mb-4"><i class="fas fa-calendar-check me-2"></i>Booking Requests</h2>

            <ul class="nav nav-tabs mb-4" id="bookingTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="pending-tab" data-bs-toggle="tab" data-bs-target="#pending" type="button" role="tab">Pending (<asp:Label ID="lblPendingCount" runat="server" Text="3"></asp:Label>)</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="confirmed-tab" data-bs-toggle="tab" data-bs-target="#confirmed" type="button" role="tab">Confirmed (<asp:Label ID="lblConfirmedCount" runat="server" Text="8"></asp:Label>)</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="completed-tab" data-bs-toggle="tab" data-bs-target="#completed" type="button" role="tab">Completed (<asp:Label ID="lblCompletedCount" runat="server" Text="12"></asp:Label>)</button>
                </li>
            </ul>

            <div class="tab-content" id="bookingTabsContent">
                <!-- Pending Bookings -->
                <div class="tab-pane fade show active" id="pending" role="tabpanel">
                    <asp:Repeater ID="rptPendingBookings" runat="server">
                        <ItemTemplate>
                            <div class="card mb-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between mb-2">
                                        <h5><%# Eval("BikeModel") %></h5>
                                        <span class="badge bg-warning">Pending</span>
                                    </div>
                                    <p class="text-muted mb-2">
                                        <i class="fas fa-user me-2"></i><%# Eval("CustomerName") %> • 
                                                    <i class="fas fa-phone me-2"></i><%# Eval("CustomerPhone") %>
                                    </p>
                                    <div class="row mb-2">
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>From: <%# Eval("StartDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>To: <%# Eval("EndDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <h4 class="mb-0"><%# Eval("Amount", "{0:C}") %></h4>
                                        <div>
                                            <asp:LinkButton ID="btnApprove" runat="server" CssClass="btn btn-success me-2" CommandArgument='<%# Eval("BookingId") %>'>Approve</asp:LinkButton>
                                            <asp:LinkButton ID="btnReject" runat="server" CssClass="btn btn-danger" CommandArgument='<%# Eval("BookingId") %>'>Reject</asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Confirmed Bookings -->
                <div class="tab-pane fade" id="confirmed" role="tabpanel">
                    <asp:Repeater ID="rptConfirmedBookings" runat="server">
                        <ItemTemplate>
                            <div class="card mb-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between mb-2">
                                        <h5><%# Eval("BikeModel") %></h5>
                                        <span class="badge bg-success">Confirmed</span>
                                    </div>
                                    <p class="text-muted mb-2">
                                        <i class="fas fa-user me-2"></i><%# Eval("CustomerName") %> • 
                                                    <i class="fas fa-phone me-2"></i><%# Eval("CustomerPhone") %>
                                    </p>
                                    <div class="row mb-2">
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>From: <%# Eval("StartDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>To: <%# Eval("EndDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <h4 class="mb-0"><%# Eval("Amount", "{0:C}") %></h4>
                                        <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn btn-outline-danger" CommandArgument='<%# Eval("BookingId") %>'>Cancel</asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Completed Bookings -->
                <div class="tab-pane fade" id="completed" role="tabpanel">
                    <asp:Repeater ID="rptCompletedBookings" runat="server">
                        <ItemTemplate>
                            <div class="card mb-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between mb-2">
                                        <h5><%# Eval("BikeModel") %></h5>
                                        <span class="badge bg-secondary">Completed</span>
                                    </div>
                                    <p class="text-muted mb-2">
                                        <i class="fas fa-user me-2"></i><%# Eval("CustomerName") %> • 
                                                    <i class="fas fa-phone me-2"></i><%# Eval("CustomerPhone") %>
                                    </p>
                                    <div class="row mb-2">
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>From: <%# Eval("StartDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                        <div class="col-md-6">
                                            <p><i class="far fa-calendar-alt me-2"></i>To: <%# Eval("EndDate", "{0:MMM dd, yyyy hh:mm tt}") %></p>
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-star text-warning me-1"></i>
                                            <span class="me-2"><%# Eval("Rating") %></span>
                                            <small class="text-muted"><%# Eval("Review") %></small>
                                        </div>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center">
                                        <h4 class="mb-0"><%# Eval("Amount", "{0:C}") %></h4>
                                        <small class="text-muted"><%# Eval("CompletionDate", "{0:MMM yyyy}") %></small>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>

        <!-- Earnings Tab -->
        <div id="earnings" class="tab-content" style="display: none;">
            <h2 class="mb-4"><i class="fas fa-wallet me-2"></i>Earnings</h2>

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card border-success">
                        <div class="card-body text-center">
                            <h2 class="text-success">
                                <asp:Label ID="lblTotalEarnings" runat="server" Text="₹24,500"></asp:Label></h2>
                            <p class="text-muted mb-0">Total Earnings</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card border-primary">
                        <div class="card-body text-center">
                            <h2>
                                <asp:Label ID="lblTotalRides" runat="server" Text="23"></asp:Label></h2>
                            <p class="text-muted mb-0">Total Rides</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Earnings History</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <asp:GridView ID="gvEarnings" runat="server" CssClass="table table-hover" AutoGenerateColumns="false" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="BookingId" HeaderText="Booking ID" />
                                <asp:BoundField DataField="BikeModel" HeaderText="Bike" />
                                <asp:BoundField DataField="BookingDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                                <asp:BoundField DataField="Duration" HeaderText="Duration" />
                                <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='badge <%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No earnings history found.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
        </div>
            </div>
        </div>

        <!-- Add Bike Modal -->
        <div class="modal fade" id="addBikeModal" tabindex="-1" aria-labelledby="addBikeModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="addBikeModalLabel">Add New Bike</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="txtBikeModel" class="form-label">Bike Model</label>
                                <asp:TextBox ID="txtBikeModel" runat="server" CssClass="form-control" placeholder="e.g., Trek Mountain Bike"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvBikeModel" runat="server" ControlToValidate="txtBikeModel" ErrorMessage="Required" CssClass="text-danger"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6">
                                <label for="ddlBikeType" class="form-label">Bike Type</label>
                                <asp:DropDownList ID="ddlBikeType" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Select type" Value="" Selected="True" />
                                    <asp:ListItem Text="Mountain Bike" Value="Mountain" />
                                    <asp:ListItem Text="Road Bike" Value="Road" />
                                    <asp:ListItem Text="Electric Bike" Value="Electric" />
                                    <asp:ListItem Text="Hybrid Bike" Value="Hybrid" />
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvBikeType" runat="server" ControlToValidate="ddlBikeType" InitialValue="" ErrorMessage="Required" CssClass="text-danger"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6">
                                <label for="txtHourlyRate" class="form-label">Hourly Rate (₹)</label>
                                <asp:TextBox ID="txtHourlyRate" runat="server" CssClass="form-control" placeholder="200" TextMode="Number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvHourlyRate" runat="server" ControlToValidate="txtHourlyRate" ErrorMessage="Required" CssClass="text-danger"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6">
                                <label for="ddlLocation" class="form-label">Location</label>
                                <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Select location" Value="" Selected="True" />
                                    <asp:ListItem Text="Central Park" Value="Central Park" />
                                    <asp:ListItem Text="Downtown" Value="Downtown" />
                                    <asp:ListItem Text="Riverside" Value="Riverside" />
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="ddlLocation" InitialValue="" ErrorMessage="Required" CssClass="text-danger"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-12">
                                <label for="txtDescription" class="form-label">Description</label>
                                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label for="fileBikeImage" class="form-label">Bike Image</label>
                                <asp:FileUpload ID="fileBikeImage" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Features</label>
                                <div class="form-check">
                                    <asp:CheckBox ID="cbIncludesHelmet" runat="server" CssClass="form-check-input" />
                                    <label class="form-check-label" for="<%= cbIncludesHelmet.ClientID %>">Includes Helmet</label>
                                </div>
                                <div class="form-check">
                                    <asp:CheckBox ID="cbIncludesLock" runat="server" CssClass="form-check-input" />
                                    <label class="form-check-label" for="<%= cbIncludesLock.ClientID %>">Includes Lock</label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveBike" runat="server" CssClass="btn btn-primary" Text="Add Bike" />
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- jQuery first, then Bootstrap JS Bundle with Popper -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        $(document).ready(function () {
            // Initialize tooltips
            $('[data-bs-toggle="tooltip"]').tooltip();

            // Handle main navigation tabs
            $('.sidebar .nav-link').click(function (e) {
                e.preventDefault();

                // Remove active class from all links
                $('.sidebar .nav-link').removeClass('active');

                // Add active class to clicked link
                $(this).addClass('active');

                // Hide all tab contents
                $('.tab-content').hide();

                // Show the selected tab content
                var tabId = $(this).attr('data-tab');
                $('#' + tabId).show();
            });

            // Initialize booking subtabs
            $('#bookingTabs button').click(function (e) {
                e.preventDefault();
                $(this).tab('show');
            });

            // Show dashboard by default
            $('#dashboard').show();
        });
    </script>
</body>
</html>
