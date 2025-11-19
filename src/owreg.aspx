<%@ Page Language="C#" AutoEventWireup="true" CodeFile="owreg.aspx.cs" Inherits="src_owreg" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bike Owner Registration</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        :root {
            --primary-color: #3498db;
            --secondary-color: #2c3e50;
            --accent-color: #e74c3c;
        }
        
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), url('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRW3A9XwMItpg5kEWEBoUDItgXAM1kntQ7R9w&s');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .registration-card {
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            border: none;
            overflow: hidden;
        }
        
        .card-header {
            background-color: var(--secondary-color);
            color: white;
            padding: 1.5rem;
            text-align: center;
        }
        
        .form-section {
            border-bottom: 1px solid #eee;
            padding-bottom: 1.5rem;
            margin-bottom: 1.5rem;
        }
        
    /*    .section-title {
            color: var(--secondary-color);
            font-weight: 600;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
        }*/
        
        .section-title i {
            margin-right: 10px;
            color: var(--primary-color);
        }
        
        .required-field::after {
            content: " *";
            color: var(--accent-color);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
            border-color: #2980b9;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.25);
        }
        
        .form-check-input:checked {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .logo {
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
        }
        
        .validation-error {
            color: var(--accent-color);
            font-size: 0.875rem;
            margin-top: 0.25rem;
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
               
             </div>
         </div>
     </nav>
 </header>
        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card registration-card">
                        <div class="card-header">
                            <div class="login-header">
                                 <img src="../assets/svg/logo-secondary.svg" alt="Urban Bike Logo" style="height: 6rem; margin-bottom: 1rem;" />
                                 <h2>Bike Owner Registration</h2>
                                  <p class="mb-0">Register your account</p>
                            </div>
                        <div class="card-body p-4">
                            </div>
                            <!-- Personal Information Section -->
                            <div class="form-section">
                                <h4 class="section-title">
                                    <i class="fas fa-user"></i> Personal Information
                                </h4>
                                
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="txtFirstName" class="form-label required-field">First Name</label>
                                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="txtLastName" class="form-label required-field">Last Name</label>
                                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                    
                                    <div class="col-md-6">
                                        <label for="txtEmail" class="form-label required-field">Email Address</label>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" required="true"></asp:TextBox>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="txtPhone" class="form-label required-field">Phone Number</label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" TextMode="Phone" required="true"></asp:TextBox>
                                    </div>
                                    
                                    <div class="col-12">
                                        <label for="txtAddress" class="form-label required-field">Street Address</label>
                                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                    
                                    <div class="col-md-4">
                                        <label for="txtCity" class="form-label required-field">City</label>
                                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="txtState" class="form-label required-field">State/Province</label>
                                        <asp:TextBox ID="txtState" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="txtZip" class="form-label required-field">ZIP/Postal Code</label>
                                        <asp:TextBox ID="txtZip" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Terms and Agreement Section -->
                            <div class="form-section">
                                <h4 class="section-title">
                                    <i class="fas fa-file-contract"></i> Terms & Agreement
                                </h4>
                                
                                <div class="mb-3">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkAgreeTerms" runat="server" CssClass="form-check-input" required="true" />
                                        <label class="form-check-label" for="chkAgreeTerms">
                                            I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms of Service</a> and <a href="#" data-bs-toggle="modal" data-bs-target="#privacyModal">Privacy Policy</a>
                                        </label>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkAgreeInsurance" runat="server" CssClass="form-check-input" required="true" />
                                        <label class="form-check-label" for="chkAgreeInsurance">
                                            I understand that RentMyBike provides basic insurance coverage and I may need additional coverage
                                        </label>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkConfirmOwnership" runat="server" CssClass="form-check-input" required="true" />
                                        <label class="form-check-label" for="chkConfirmOwnership">
                                            I confirm that I am the legal owner of this bicycle and have the right to rent it
                                        </label>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary px-4" OnClick="btnSubmit_Click" />
                            </div>
                            
                            <!-- Success Message -->
                            <asp:Panel ID="pnlSuccess" runat="server" CssClass="alert alert-success mt-3" Visible="false">
                                <i class="fas fa-check-circle me-2"></i>
                                <asp:Literal ID="litSuccessMessage" runat="server"></asp:Literal>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Terms Modal -->
        <div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="termsModalLabel">Terms of Service</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>Bike Owner Agreement</h6>
                        <p>By registering your bike with RentMyBike, you agree to the following terms:</p>
                        <ul>
                            <li>You are the legal owner of the bicycle or have authorization from the owner</li>
                            <li>The bicycle is in safe working condition</li>
                            <li>You will maintain appropriate insurance coverage</li>
                            <li>RentMyBike takes a 15% commission on each rental</li>
                            <li>You are responsible for any misrepresentation of your bike's condition</li>
                        </ul>
                        <p>Full terms available at our website.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-primary" data-bs-dismiss="modal">I Understand</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Privacy Modal -->
        <div class="modal fade" id="privacyModal" tabindex="-1" aria-labelledby="privacyModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="privacyModalLabel">Privacy Policy</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>Data Collection and Use</h6>
                        <p>We collect personal information to:</p>
                        <ul>
                            <li>Verify your identity as a bike owner</li>
                            <li>Process payments and commissions</li>
                            <li>Provide customer support</li>
                            <li>Improve our services</li>
                        </ul>
                        <p>We do not sell your personal information to third parties.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-primary" data-bs-dismiss="modal">I Understand</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>