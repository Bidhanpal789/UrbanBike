<%@ Page Language="C#" AutoEventWireup="true" CodeFile="kyc.aspx.cs" Inherits="src_kyc" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bike Rental KYC Registration</title>
    <link rel="icon" type="image/x-icon" href="assets/svg/logo.svg" />

    <!-- Bootstrap 5 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css "/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
    
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), 
                        url('https://images.unsplash.com/photo-1485965120184-e220f721d03e?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover; 
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
        }
        
        .kyc-card {
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            margin: 30px 0;
        }
        
        .form-header {
            background-color: #28a745;
            color: white;
            padding: 20px;
            text-align: center;
        }
        
        .form-section {
            padding: 20px;
            border-bottom: 1px solid #eee;
        }
        
        .section-title {
            color: #28a745;
            font-weight: 600;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }
        
        .section-title i {
            margin-right: 10px;
        }
        
        .required-field::after {
            content: " *";
            color: #dc3545;
        }
        
        .btn-bike {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
        
        .btn-bike:hover {
            background-color: #218838;
            color: white;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #28a745;
            box-shadow: 0 0 0 0.25rem rgba(40, 167, 69, 0.25);
        }
        
        .license-preview {
            width: 100%;
            height: 150px;
            background-color: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
            overflow: hidden;
        }
        
        .license-preview img {
            max-width: 100%;
            max-height: 100%;
        }
        
        .validation-error {
            color: #dc3545;
            font-size: 0.875em;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="kyc-card">
                        <!-- Form Header -->
                        <div class="form-header">
                            <h2><i class="fas fa-bicycle me-2"></i>Bike Rental KYC Registration</h2>
                            <p class="mb-0">Complete this form to verify your identity for bike rentals</p>
                        </div>
                        
                        <!-- Personal Information Section -->
                        <div class="form-section">
                            <h5 class="section-title"><i class="fas fa-user-circle"></i> Personal Information</h5>
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <label for="txtFirstName" class="form-label required-field">First Name</label>
                                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                                        ControlToValidate="txtFirstName" ErrorMessage="First name is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-4">
                                    <label for="txtMiddleName" class="form-label">Middle Name</label>
                                    <asp:TextBox ID="txtMiddleName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-4">
                                    <label for="txtLastName" class="form-label required-field">Last Name</label>
                                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                                        ControlToValidate="txtLastName" ErrorMessage="Last name is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-6">
                                    <label for="txtDOB" class="form-label required-field">Date of Birth</label>
                                    <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvDOB" runat="server" 
                                        ControlToValidate="txtDOB" ErrorMessage="Date of birth is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-6">
                                    <label for="ddlGender" class="form-label required-field">Gender</label>
                                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                                        <asp:ListItem Value="" Selected="True" Text="Select Gender"></asp:ListItem>
                                        <asp:ListItem Value="male" Text="Male"></asp:ListItem>
                                        <asp:ListItem Value="female" Text="Female"></asp:ListItem>
                                        <asp:ListItem Value="other" Text="Other"></asp:ListItem>
                                    </asp:DropDownList>
                                    <%--<asp:RequiredFieldValidator ID="rfvGender" runat="server" 
                                        ControlToValidate="ddlGender" InitialValue="" ErrorMessage="Gender is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                            </div>
                        </div>

                        <!-- Contact Information Section -->
                        <div class="form-section">
                            <h5 class="section-title"><i class="fas fa-phone-alt"></i> Contact Information</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="txtEmail" class="form-label required-field">Email Address</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                        ControlToValidate="txtEmail" ErrorMessage="Email is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                    <%--<asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                        ControlToValidate="txtEmail" ErrorMessage="Invalid email format" 
                                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>--%>
                                </div>
                                <div class="col-md-6">
                                    <label for="txtPhone" class="form-label required-field">Phone Number</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" TextMode="Phone"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                                        ControlToValidate="txtPhone" ErrorMessage="Phone number is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-12">
                                    <label for="txtAddress" class="form-label required-field">Address</label>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                                        ControlToValidate="txtAddress" ErrorMessage="Address is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-4">
                                    <label for="txtCity" class="form-label required-field">City</label>
                                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                                        ControlToValidate="txtCity" ErrorMessage="City is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-4">
                                    <label for="txtState" class="form-label required-field">State</label>
                                    <asp:TextBox ID="txtState" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvState" runat="server" 
                                        ControlToValidate="txtState" ErrorMessage="State is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-4">
                                    <label for="txtZipCode" class="form-label required-field">ZIP Code</label>
                                    <asp:TextBox ID="txtZipCode" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvZipCode" runat="server" 
                                        ControlToValidate="txtZipCode" ErrorMessage="ZIP code is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                            </div>
                        </div>

                        <!-- Identification Section -->
                        <div class="form-section">
                            <h5 class="section-title"><i class="fas fa-id-card"></i> Identification</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="ddlIDType" class="form-label required-field">ID Type</label>
                                    <asp:DropDownList ID="ddlIDType" runat="server" CssClass="form-select" required>
                                        <asp:ListItem Value="" Selected="True" Text="Select ID Type"></asp:ListItem>
                                        <asp:ListItem Value="driver-license" Text="Driver's License"></asp:ListItem>
                                        <asp:ListItem Value="passport" Text="Passport"></asp:ListItem>
                                        <asp:ListItem Value="national-id" Text="National ID"></asp:ListItem>
                                    </asp:DropDownList>
                                    <%--<asp:RequiredFieldValidator ID="rfvIDType" runat="server" 
                                        ControlToValidate="ddlIDType" InitialValue="" ErrorMessage="ID type is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-md-6">
                                    <label for="txtIDNumber" class="form-label required-field">ID Number</label>
                                    <asp:TextBox ID="txtIDNumber" runat="server" CssClass="form-control" required></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvIDNumber" runat="server" 
                                        ControlToValidate="txtIDNumber" ErrorMessage="ID number is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-12">
                                    <label class="form-label required-field">Upload ID Document</label>
                                    <div class="license-preview">
                                        <span class="text-muted">Preview will appear here</span>
                                    </div>
                                    <asp:FileUpload ID="fuIDDocument" runat="server" CssClass="form-control" accept="image/*,.pdf" />
                                    <%--<asp:RequiredFieldValidator ID="rfvIDDocument" runat="server" 
                                        ControlToValidate="fuIDDocument" ErrorMessage="ID document is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                            </div>
                        </div>

                        <!-- Bike Rental Specific Information -->
                        <div class="form-section">
                            <h5 class="section-title"><i class="fas fa-bicycle"></i> Rental Information</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="txtLicenseNumber" class="form-label required-field">Driver's License Number</label>
                                    <asp:TextBox ID="txtLicenseNumber" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvLicenseNumber" runat="server" 
                                        ControlToValidate="txtLicenseNumber" ErrorMessage="License number is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                                <div class="col-md-6">
                                    <label for="txtLicenseExpiry" class="form-label required-field">License Expiry Date</label>
                                    <asp:TextBox ID="txtLicenseExpiry" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="rfvLicenseExpiry" runat="server" 
                                        ControlToValidate="txtLicenseExpiry" ErrorMessage="License expiry date is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                                <div class="col-12">
                                    <label class="form-label required-field">Upload Driver's License</label>
                                    <div class="license-preview">
                                        <span class="text-muted">Preview will appear here</span>
                                    </div>
                                    <asp:FileUpload ID="fuLicense" runat="server" CssClass="form-control" accept="image/*,.pdf" />
                                    <%--<asp:RequiredFieldValidator ID="rfvLicense" runat="server" 
                                        ControlToValidate="fuLicense" ErrorMessage="License document is required" 
                                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>--%>
                                </div>
                            </div>
                        </div>

                        <!-- Terms and Conditions -->
                        <div class="form-section">
                            <h5 class="section-title"><i class="fas fa-file-contract"></i> Terms & Conditions</h5>
                            <div class="form-check mb-3">
                                <asp:CheckBox ID="cbTerms" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label" for="cbTerms">
                                    I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a> of the bike rental service
                                </label>
                                <%--<asp:CustomValidator ID="cvTerms" runat="server" 
                                    ErrorMessage="You must accept the terms and conditions" 
                                    CssClass="validation-error" Display="Dynamic"
                                    ClientValidationFunction="validateTerms"></asp:CustomValidator>--%>
                            </div>
                            <div class="form-check">
                                <asp:CheckBox ID="cbPrivacy" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label" for="cbPrivacy">
                                    I consent to the processing of my personal data for rental purposes
                                </label>
                                <%--<asp:CustomValidator ID="cvPrivacy" runat="server" 
                                    ErrorMessage="You must consent to data processing" 
                                    CssClass="validation-error" Display="Dynamic"
                                    ClientValidationFunction="validatePrivacy"></asp:CustomValidator>--%>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <div class="form-section text-center">
                            <asp:Button ID="btnSubmit" runat="server" Text="Submit KYC Application" 
                                CssClass="btn btn-bike btn-lg" OnClick="btnSubmit_Click" />
                            <i class="fas fa-paper-plane me-2"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Terms Modal -->
        <div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title" id="termsModalLabel">Bike Rental Terms and Conditions</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>1. Rental Agreement</h6>
                        <p>By renting a bike, you agree to our terms and conditions. The rental period begins when you take possession of the bike and ends when the bike is returned to our designated location.</p>
                        
                        <h6>2. Eligibility</h6>
                        <p>You must be at least 18 years old with a valid driver's license to rent a bike. You must complete our KYC verification process before your first rental.</p>
                        
                        <h6>3. Rental Fees</h6>
                        <p>Rental fees are calculated based on the duration of use. Late returns will incur additional charges.</p>
                        
                        <h6>4. Bike Care</h6>
                        <p>You are responsible for the bike during the rental period. Any damage or loss will be charged to your account.</p>
                        
                        <h6>5. Safety</h6>
                        <p>Helmets are provided and must be worn at all times while riding. Follow all traffic laws and regulations.</p>
                        
                        <h6>6. Cancellation Policy</h6>
                        <p>Reservations can be cancelled up to 24 hours before the rental period without penalty.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Form Validation Script -->
    <script>
        // Client-side validation for checkboxes
        function validateTerms(sender, args) {
            args.IsValid = document.getElementById('<%= cbTerms.ClientID %>').checked;
        }

        function validatePrivacy(sender, args) {
            args.IsValid = document.getElementById('<%= cbPrivacy.ClientID %>').checked;
        }

        // Preview image when file is selected
        document.getElementById('<%= fuIDDocument.ClientID %>').addEventListener('change', function(e) {
            const preview = document.querySelectorAll('.license-preview')[0];
            const file = e.target.files[0];
            const reader = new FileReader();
            
            reader.onload = function() {
                preview.innerHTML = `<img src="${reader.result}" alt="ID Preview">`;
            }
            
            if (file) {
                reader.readAsDataURL(file);
            }
        });
        
        document.getElementById('<%= fuLicense.ClientID %>').addEventListener('change', function (e) {
            const preview = document.querySelectorAll('.license-preview')[1];
            const file = e.target.files[0];
            const reader = new FileReader();

            reader.onload = function () {
                preview.innerHTML = `<img src="${reader.result}" alt="License Preview">`;
            }

            if (file) {
                reader.readAsDataURL(file);
            }
        });
    </script>
</body>
</html>