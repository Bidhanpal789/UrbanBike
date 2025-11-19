
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="src_Dash_Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />cr
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Urban Bike - Admin Dashboard</title>
    <link href="../../assets/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../../assets/css/custom.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css" />
    <script type="text/javascript">
        window.history.forward();
        function noBack() {
            window.history.forward();
        }
    </script>
    <style>
        :root {
            --sidebar-width: 250px;
            --sidebar-collapsed-width: 80px;
            --topbar-height: 60px;
            --transition-speed: 0.3s;
        }

        body {
            overflow-x: hidden;
        }

        /* Sidebar Styles */
        #sidebar {
            width: var(--sidebar-width);
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #343a40;
            color: white;
            transition: all var(--transition-speed) ease;
            z-index: 1000;
            padding-top: var(--topbar-height);
        }

        #sidebar.collapsed {
            width: var(--sidebar-collapsed-width);
        }

        #sidebar.collapsed .sidebar-link-text {
            display: none;
        }

        #sidebar.collapsed .sidebar-header strong {
            display: none;
        }

        #sidebar.collapsed .sidebar-header .toggle-btn {
            transform: rotate(180deg);
        }

        .sidebar-header {
            padding: 1rem;
            background: rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
        }

        .sidebar-menu {
            padding: 1rem 0;
            overflow-y: auto;
            height: calc(100% - var(--topbar-height));
        }

        .sidebar-link {
            padding: 0.75rem 1rem;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            display: flex;
            align-items: center;
            transition: all 0.2s;
        }

        .sidebar-link:hover {
            color: white;
            background: rgba(255, 255, 255, 0.1);
        }

        .sidebar-link.active {
            color: white;
            background: rgba(255, 255, 255, 0.2);
        }

        .sidebar-link i {
            margin-right: 1rem;
            font-size: 1.25rem;
            min-width: 30px;
            text-align: center;
        }

        /* Main Content Styles */
        #main-content {
            margin-left: var(--sidebar-width);
            transition: all var(--transition-speed) ease;
            min-height: 100vh;
            background: #f8f9fa;
        }

        #main-content.expanded {
            margin-left: var(--sidebar-collapsed-width);
        }

        #main-content.full-width {
            margin-left: 0;
        }

        .topbar {
            height: var(--topbar-height);
            background: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            display: flex;
            align-items: center;
            padding: 0 1.5rem;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .content-container {
            padding: 1.5rem;
        }

        .card {
            border: none;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            margin-bottom: 1.5rem;
        }

        /* Responsive Styles */
        @media (max-width: 768px) {
            #sidebar {
                left: calc(-1 * var(--sidebar-width));
            }

            #sidebar.collapsed {
                left: 0;
                width: var(--sidebar-collapsed-width);
            }

            #main-content {
                margin-left: 0;
            }

            #main-content.expanded {
                margin-left: 0;
            }

            .sidebar-overlay {
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(0, 0, 0, 0.5);
                z-index: 999;
                display: none;
            }

            body.sidebar-open .sidebar-overlay {
                display: block;
            }

            body.sidebar-open #sidebar {
                left: 0;
                width: var(--sidebar-width);
            }

            body.sidebar-open #sidebar.collapsed {
                width: var(--sidebar-width);
            }

            body.sidebar-open #sidebar.collapsed .sidebar-link-text {
                display: inline;
            }

            body.sidebar-open #sidebar.collapsed .sidebar-header strong {
                display: inline;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Sidebar Overlay (Mobile Only) -->
        <div class="sidebar-overlay"></div>

        <!-- Sidebar -->
        <div id="sidebar" class="collapsed">
            <div class="sidebar-header">
                <strong>Urban Bike</strong>
                <button type="button" class="btn btn-sm btn-light toggle-btn" id="sidebarToggle">
                    <i class="bi bi-chevron-left"></i>
                </button>
            </div>
            <div class="sidebar-menu">
                <a href="#" class="sidebar-link active">
                    <i class="bi bi-speedometer2"></i>
                    <span class="sidebar-link-text">Dashboard</span>
                </a>
                <a href="../bikeInventory.aspx" class="sidebar-link">
                    <i class="bi bi-bicycle"></i>
                    <span class="sidebar-link-text">Bike Inventory</span>
                </a>


                <a href="../resrvation.aspx" class="sidebar-link">
                    <i class="bi bi-calendar-check"></i>
                    <span class="sidebar-link-text">Reservations</span>
                </a>
                <a href="../bikecatalog.aspx" class="sidebar-link">
                    <i class="bi bi-people"></i>
                    <span class="sidebar-link-text">Catalog</span>
                </a>
                <a href="#" class="sidebar-link">
                    <i class="bi bi-credit-card"></i>
                    <span class="sidebar-link-text">Payments</span>
                </a>
                <a href="#" class="sidebar-link">
                    <i class="bi bi-gear"></i>
                    <span class="sidebar-link-text">Settings</span>
                </a>
                
            </div>
        </div>

        <!-- Main Content -->
        <div id="main-content" class="expanded">
            <!-- Topbar -->
            <div class="topbar">
                <button type="button" class="btn btn-sm btn-outline-secondary me-3 d-md-none" id="mobileSidebarToggle">
                    <i class="bi bi-list"></i>
                </button>
                <h5 class="mb-0">Dashboard</h5>
                <div class="ms-auto d-flex align-items-center">
                    <div class="dropdown">
                        <button class="btn btn-light dropdown-toggle" type="button" id="userDropdown" data-bs-toggle="dropdown">
                            <i class="bi bi-person-circle me-1"></i>
                            <span>Admin</span>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="#"><i class="bi bi-person me-2"></i>Profile</a></li>
                            <li><a class="dropdown-item" href="#"><i class="bi bi-gear me-2"></i>Settings</a></li>
                            <li><hr class="dropdown-divider" /></li>
                            <li><a class="dropdown-item" href="../Login.aspx"><i class="bi bi-box-arrow-left me-2"></i>Logout</a></li>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Content -->
            <div class="content-container">
                <div class="row">
                    <div class="col-md-6 col-lg-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-muted mb-2">Total Bikes</h6>
                                        <h3 class="mb-0">42</h3>
                                    </div>
                                    <div class="bg-primary bg-opacity-10 p-3 rounded">
                                        <i class="bi bi-bicycle text-primary fs-4"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-muted mb-2">Active Rentals</h6>
                                        <h3 class="mb-0">18</h3>
                                    </div>
                                    <div class="bg-success bg-opacity-10 p-3 rounded">
                                        <i class="bi bi-calendar-check text-success fs-4"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-muted mb-2">Revenue</h6>
                                        <h3 class="mb-0">$3,250</h3>
                                    </div>
                                    <div class="bg-warning bg-opacity-10 p-3 rounded">
                                        <i class="bi bi-currency-dollar text-warning fs-4"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-lg-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-muted mb-2">Customers</h6>
                                        <h3 class="mb-0">156</h3>
                                    </div>
                                    <div class="bg-info bg-opacity-10 p-3 rounded">
                                        <i class="bi bi-people text-info fs-4"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row mt-4">
                    <div class="col-lg-8">
                        <div class="card">
                            <div class="card-header">
                                <h6 class="mb-0">Recent Rentals</h6>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Customer</th>
                                                <th>Bike</th>
                                                <th>Date</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>#UB1254</td>
                                                <td>John Smith</td>
                                                <td>Yamaha R15</td>
                                                <td>2023-06-15</td>
                                                <td><span class="badge bg-success">Active</span></td>
                                                <td><a href="#" class="btn btn-sm btn-outline-primary">View</a></td>
                                            </tr>
                                            <tr>
                                                <td>#UB1253</td>
                                                <td>Sarah Johnson</td>
                                                <td>Honda CB500F</td>
                                                <td>2023-06-14</td>
                                                <td><span class="badge bg-success">Active</span></td>
                                                <td><a href="#" class="btn btn-sm btn-outline-primary">View</a></td>
                                            </tr>
                                            <tr>
                                                <td>#UB1252</td>
                                                <td>Michael Brown</td>
                                                <td>Kawasaki Ninja 650</td>
                                                <td>2023-06-12</td>
                                                <td><span class="badge bg-secondary">Completed</span></td>
                                                <td><a href="#" class="btn btn-sm btn-outline-primary">View</a></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="card">
                            <div class="card-header">
                                <h6 class="mb-0">Quick Actions</h6>
                            </div>
                            <div class="card-body">
                                <div class="d-grid gap-2">
                                    <button class="btn btn-primary">
                                        <i class="bi bi-plus-circle me-2"></i>Add New Bike
                                    </button>
                                    <button class="btn btn-outline-primary">
                                        <i class="bi bi-calendar-plus me-2"></i>Create Reservation
                                    </button>
                                    <button class="btn btn-outline-secondary">
                                        <i class="bi bi-person-plus me-2"></i>Add Customer
                                    </button>
                                    <button class="btn btn-outline-success">
                                        <i class="bi bi-file-earmark-text me-2"></i>Generate Report
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.min.js"></script>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const sidebar = document.getElementById('sidebar');
            const mainContent = document.getElementById('main-content');
            const sidebarToggle = document.getElementById('sidebarToggle');
            const mobileSidebarToggle = document.getElementById('mobileSidebarToggle');
            const sidebarOverlay = document.querySelector('.sidebar-overlay');
            
            // Toggle sidebar on desktop
            sidebarToggle.addEventListener('click', function() {
                sidebar.classList.toggle('collapsed');
                mainContent.classList.toggle('expanded');
            });
            
            // Toggle sidebar on mobile
            mobileSidebarToggle.addEventListener('click', function() {
                document.body.classList.toggle('sidebar-open');
            });
            
            // Close sidebar when clicking overlay on mobile
            sidebarOverlay.addEventListener('click', function() {
                document.body.classList.remove('sidebar-open');
            });
            
            // Automatically collapse sidebar on small screens
            function handleResize() {
                if (window.innerWidth <= 768) {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.remove('expanded');
                } else {
                    document.body.classList.remove('sidebar-open');
                }
            }
            
            // Initialize and add resize listener
            handleResize();
            window.addEventListener('resize', handleResize);
            
            // Activate current menu item
            const currentPath = window.location.pathname.split('/').pop() || 'dashboard';
            document.querySelectorAll('.sidebar-link').forEach(link => {
                if (link.getAttribute('href').includes(currentPath)) {
                    link.classList.add('active');
                }
            });
        });
    </script>
    <script type="text/javascript">
        window.history.forward();
        function noBack() {
            window.history.forward();
        }
    </script>
</body>
</html>