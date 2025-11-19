<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="src_Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register</title>
    <link rel="icon" type="image/x-icon" href="assets/svg/logo.svg" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/css/custom.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
    <style>
        .registration-section {
            background: url('https://images.unsplash.com/photo-1558981806-ec527fa84c39') no-repeat center center;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
        }

        .registration-card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .registration-header {
            background-color: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 2rem;
            text-align: center;
        }

        .registration-body {
            padding: 2rem;
            background-color: rgba(255, 255, 255, 0.9);
        }

        .btn-register {
            background-color: #ffc107;
            border: none;
            font-weight: 600;
        }

            .btn-register:hover {
                background-color: #e0a800;
            }

        .password-strength {
            height: 5px;
            margin-top: 5px;
            background-color: #e9ecef;
            border-radius: 3px;
            overflow: hidden;
        }

        .password-strength-bar {
            height: 100%;
            width: 0%;
            transition: width 0.3s ease;
        }

        .password-hint {
            font-size: 0.8rem;
            color: #6c757d;
            margin-top: 5px;
        }
    </style>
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
        <main>
            <!-- Registration Section -->
            <section class="registration-section">
                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-md-8 col-lg-6">
                            <div class="registration-card">
                                <div class="registration-header">
                                    <img src="../assets/svg/logo-secondary.svg" alt="Urban Bike Logo" style="height: 5rem; margin-bottom: 1rem;" />
                                    <h2>Create Your Account</h2>
                                    <p class="mb-0">Join Urban Bike today</p>
                                </div>
                                <div class="registration-body">
                                    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger">
                                        <asp:Literal ID="litMessage" runat="server" />
                                    </asp:Panel>

                                    <div class="row">
                                        <div class="col-md-12 mb-3 ">
                                            <asp:Label Text="Select User Type" runat="server" />
                                            <!-- Simple dropdown for bike types -->
                                            <asp:DropDownList ID="ddlUserTpe" runat="server" CssClass="form-control">
                                                <asp:ListItem Text="--Select--" Value="0" Selected="True"></asp:ListItem>
                                                <asp:ListItem Text="Partner" Value="1"></asp:ListItem>
                                                <asp:ListItem Text="User" Value="2"></asp:ListItem>
                                                <%--<asp:ListItem Text="Electric Bik" Value="3"></asp:ListItem>--%>
                                            </asp:DropDownList>
                                        </div>
                                    
                                    <div class="col-md-6 mb-3">
                                        <label for="txtFirstName" class="form-label">First Name</label>
                                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"
                                            placeholder="Enter first name" required="required"></asp:TextBox>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="txtLastName" class="form-label">Last Name</label>
                                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"
                                            placeholder="Enter last name" required="required"></asp:TextBox>
                                    </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="txtEmail" class="form-label">Email Address</label>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                            placeholder="Enter email" TextMode="Email" required="required"></asp:TextBox>
                                    </div>

                                    <div class="mb-3">
                                        <label for="txtPhone" class="form-label">Phone Number</label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"
                                            placeholder="Enter phone number" TextMode="Phone" required="required"></asp:TextBox>
                                    </div>

                                               <!-- Verify link -->
                                   <div class="d-flex justify-content-between align-items-center mb-3">
                                          <a href="#" class="btn btn-link p-0" data-bs-toggle="modal" data-bs-target="#verificationModal">Verify mobile number</a>
                                  </div>

                                    
                   
                                    <div class="mb-3">
                                        <label for="txtPassword" class="form-label">Password</label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                                placeholder="Create password" TextMode="Password" required="required"></asp:TextBox>
                                            <button class="btn btn-outline-secondary" type="button" id="btnTogglePassword">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </div>
                                        <div class="password-strength">
                                            <div id="passwordStrengthBar" class="password-strength-bar"></div>
                                        </div>
                                        <div class="password-hint">
                                            Password must be at least 8 characters with uppercase, lowercase, and number
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label for="txtConfirmPassword" class="form-label">Confirm Password</label>
                                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"
                                            placeholder="Confirm password" TextMode="Password" required="required"></asp:TextBox>
                                        <div class="invalid-feedback" id="passwordMatchFeedback">
                                            Passwords do not match
                                        </div>
                                    </div>

                                    <div class="mb-3 form-check">
                                        <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" required="required" />
                                        <label class="form-check-label" for="chkTerms">
                                            I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                                        </label>
                                    </div>

                                    <div class="d-grid mb-3">
                                       <center> <asp:Label Text="" ID="lblError" CssClass="my-3" runat="server" /></center>
                                        <asp:Button ID="btnRegister" runat="server" Text="Create Account"
                                            CssClass="btn btn-register btn-lg" OnClick="btnRegister_Click" />
                                    </div>

                                    <hr class="my-4" />

                                    <div class="text-center">
                                        <p class="mb-0">Already have an account? <a href="Login.aspx" class="text-decoration-none fw-bold">Sign in</a></p>
                                    </div>
                                </div>
                            </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </main>

        <!-- Terms and Conditions Modal -->
        <div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="termsModalLabel">Terms and Conditions</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>1. Rental Agreement</h6>
                        <p>By registering an account with Urban Bike, you agree to our rental terms and conditions...</p>

                        <h6>2. Eligibility</h6>
                        <p>You must be at least 18 years old with a valid driver's license to rent our motorcycles...</p>

                        <h6>3. Privacy Policy</h6>
                        <p>We collect and use your personal information in accordance with our privacy policy...</p>

                        <h6>4. Fees and Payments</h6>
                        <p>All rental fees are due at the time of reservation or pickup. Late returns will incur additional charges...</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>

        <footer class="bg-dark text-white py-4 mt-5">
            <div class="container text-center">
                <p class="mb-0">&copy; 2023 Urban Bike Rentals. All rights reserved.</p>
            </div>
        </footer>
    </form>


       <!-- OTP Verification Modal -->
    <div class="modal fade" id="verificationModal" tabindex="-1" aria-labelledby="otpModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="otpModalLabel">Verify Mobile Number</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-2">We have sent a 6-digit OTP to your mobile number.</p>
                    <div class="mb-3">
                        <label for="otpInput" class="form-label">Enter OTP</label>
                        <input type="text" id="otpInput" maxlength="6" class="form-control" placeholder="Enter OTP">
                    </div>
                    <div id="otpMessage" class="text-success" style="display: none;">✅ Verified Successfully!</div>
                    <div id="otpError" class="text-danger" style="display: none;">❌ Invalid OTP. Try again.</div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="verifyOTP()">Verify</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script>
        let simulatedOTP = "123456"; // Simulated OTP. In real app, generate and send dynamically.

        function verifyOTP() {
            const userInput = document.getElementById("otpInput").value;
            const message = document.getElementById("otpMessage");
            const error = document.getElementById("otpError");

            if (userInput === simulatedOTP) {
                message.style.display = "block";
                error.style.display = "none";
            } else {
                message.style.display = "none";
                error.style.display = "block";
            }
        }

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.min.js"></script>

    <script>
        // Toggle password visibility
        document.getElementById('btnTogglePassword').addEventListener('click', function () {
            const passwordField = document.getElementById('<%= txtPassword.ClientID %>');
            const confirmField = document.getElementById('<%= txtConfirmPassword.ClientID %>');
            const icon = this.querySelector('i');

            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                confirmField.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                passwordField.type = 'password';
                confirmField.type = 'password';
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

        // Password strength indicator
        document.getElementById('<%= txtPassword.ClientID %>').addEventListener('input', function () {
            const password = this.value;
            const strengthBar = document.getElementById('passwordStrengthBar');
            let strength = 0;

            // Length check
            if (password.length >= 8) strength += 25;
            if (password.length >= 12) strength += 25;

            // Complexity checks
            if (/[A-Z]/.test(password)) strength += 25;
            if (/[0-9]/.test(password)) strength += 25;

            // Update strength bar
            strengthBar.style.width = strength + '%';

            // Update color
            if (strength < 50) {
                strengthBar.style.backgroundColor = '#dc3545';
            } else if (strength < 75) {
                strengthBar.style.backgroundColor = '#fd7e14';
            } else {
                strengthBar.style.backgroundColor = '#28a745';
            }
        });

        // Confirm password validation
        document.getElementById('<%= txtConfirmPassword.ClientID %>').addEventListener('input', function () {
            const password = document.getElementById('<%= txtPassword.ClientID %>').value;
            const confirmPassword = this.value;
            const feedback = document.getElementById('passwordMatchFeedback');

            if (confirmPassword && password !== confirmPassword) {
                this.classList.add('is-invalid');
                feedback.style.display = 'block';
            } else {
                this.classList.remove('is-invalid');
                feedback.style.display = 'none';
            }
        });

        // Form validation
        (function () {
            'use strict'

            // Fetch all the forms we want to apply custom Bootstrap validation styles to
            var forms = document.querySelectorAll('.needs-validation')

            // Loop over them and prevent submission
            Array.prototype.slice.call(forms)
                .forEach(function (form) {
                    form.addEventListener('submit', function (event) {
                        if (!form.checkValidity()) {
                            event.preventDefault()
                            event.stopPropagation()
                        }

                        form.classList.add('was-validated')
                    }, false)
                })
        })()
    </script>
</body>
</html>
