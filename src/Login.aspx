
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="src_Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
    <title>Urban Bike - Login</title>
    <link rel="icon" type="image/x-icon" href="../assets/svg/logo.svg" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/css/custom.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <%--<style>
        .login-section {
            background: linear-gradient(rgba(0, 0, 0, 0.7), url('https://images.unsplash.com/photo-1558981806-ec527fa84c39') no-repeat center center;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding-top: 80px; /* Account for fixed navbar */
        }
        
        .login-card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            margin: 2rem 0;
        }
        
        .login-header {
            background-color: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 2rem;
            text-align: center;
        }
        
        .login-body {
            padding: 2rem;
            background-color: rgba(255, 255, 255, 0.9);
        }
        
        .btn-login {
            background-color: #ffc107;
            border: none;
            font-weight: 600;
        }
        
        .btn-login:hover {
            background-color: #e0a800;
        }
        
        .navbar-transparent {
            background-color: transparent !important;
        }
    </style>--%>

    <%-- <script type="text/javascript">
        window.history.bacword();
        function noBack() {
            window.history.bacword();
        }
    </script>--%>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <nav id="navbar-example2" class="navbar navbar-expand-lg fixed-top navbar-transparent">
                <div class="container">
                    <a class="navbar-brand" href="../Default.aspx">
                        <img src="../assets/svg/logo-primary.svg" alt="Urban Bike Logo" class="img-fluid" style="height: 3rem" />
                    </a>
                    <button class="navbar-toggler border border-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <i class="bi bi-list text-light"></i>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                            <li class="nav-item">
                                <a class="nav-link text-primary" href="../Default.aspx#Home">Home</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-primary" href="../Default.aspx#Fleet">Our Fleet</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-primary" href="../Default.aspx#Pricing">Pricing</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-primary" href="../Default.aspx#About">About</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-primary" href="../Default.aspx#Contact">Contact</a>
                            </li>
                        </ul>
                        <div class="d-flex">
                            <a href="Login.aspx" class="btn btn-outline-warning me-2">Login</a>
                            <a href="../src/Register.aspx" class="btn btn-primary">Register</a>
                        </div>
                    </div>
                </div>
            </nav>
        </header>

        <section class="login-section">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8 col-lg-6">
                        <div class="login-card">
                            <div class="login-header">
                                <img src="../assets/svg/logo-secondary.svg" alt="Urban Bike Logo" style="height: 6rem; margin-bottom: 1rem;" />
                                <h2>Welcome Back Rider</h2>
                                <p class="mb-0">Login to access your account</p>
                            </div>
                            <div class="login-body">
                                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger">
                                    <asp:Literal ID="litMessage" runat="server" />
                                </asp:Panel>

                                <div class="mb-3">
                                    <label for="txtEmail" class="form-label">Username</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                        placeholder="Enter your Username" TextMode="Email" required="required"></asp:TextBox>
                                    <div class="invalid-feedback">
                                        Please enter a valid email address.
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="txtPassword" class="form-label">Password</label>
                                    <div class="input-group">
                                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                            placeholder="Enter your password" TextMode="Password" required="required"></asp:TextBox>
                                        <button class="btn btn-outline-secondary" type="button" id="btnTogglePassword">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                    </div>
                                    <div class="invalid-feedback">
                                        Please enter your password.
                                    </div>
                                </div>

                                <div class="mb-3 form-check">
                                    <asp:CheckBox ID="chkRemember" runat="server" CssClass="form-check-input" />
                                    <label class="form-check-label" for="chkRemember">Remember me</label>
                                </div>

                                <div class="d-grid mb-3">
                                    <asp:Button ID="btnLogin" runat="server" Text="Login"
                                        CssClass="btn btn-login btn-lg" OnClick="btnLogin_Click" />
                                </div>

                                <div class="text-center mb-3">
                                    <a href="../src/forgotpass.aspx" class="text-decoration-none">Forgot password?</a>
                                </div>

                                <hr class="my-4" />

                                <div class="text-center">
                                    <p class="mb-0">Don't have an account? <a href="registration.aspx" class="text-decoration-none fw-bold">Register here</a></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </form>

    <%-- JavaScript Libraries --%>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.min.js"></script>

    <script>
        // Toggle password visibility
        document.getElementById('btnTogglePassword').addEventListener('click', function () {
            const passwordField = document.getElementById('<%= txtPassword.ClientID %>');
            const icon = this.querySelector('i');

            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                passwordField.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        });

        // Navbar scroll effect
        window.addEventListener('scroll', function () {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('bg-primary', 'shadow-sm');
                navbar.classList.remove('navbar-transparent');
                navbar.querySelectorAll('.nav-link').forEach(link => {
                    link.classList.remove('text-primary');
                    link.classList.add('text-secondary');
                });
                navbar.querySelector('.navbar-brand img').src = '../assets/svg/logo-secondary.svg';
            } else {
                navbar.classList.remove('bg-primary', 'shadow-sm');
                navbar.classList.add('navbar-transparent');
                navbar.querySelectorAll('.nav-link').forEach(link => {
                    link.classList.add('text-primary');
                    link.classList.remove('text-secondary');
                });
                navbar.querySelector('.navbar-brand img').src = '../assets/svg/logo-primary.svg';
            }
        });

        // Initialize Bootstrap components
        document.addEventListener('DOMContentLoaded', function () {
            // Initialize tooltips
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl)
            });

            // Form validation
            var forms = document.querySelectorAll('.needs-validation');
            Array.prototype.slice.call(forms).forEach(function (form) {
                form.addEventListener('submit', function (event) {
                    if (!form.checkValidity()) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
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
