<%@ Page Language="C#" AutoEventWireup="true" CodeFile="bikereg.aspx.cs" Inherits="src_bikereg" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

      <style>
        .form-container {
            max-width: 800px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            background-color: #fff;
        }
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-header h2 {
            color: #0d6efd;
            font-weight: 600;
        }
        .form-header p {
            color: #6c757d;
        }
        .required-field::after {
            content: " *";
            color: #dc3545;
        }
        .file-preview {
            width: 150px;
            height: 120px;
            object-fit: cover;
            border-radius: 5px;
            border: 1px dashed #dee2e6;
            display: none;
        }
        .document-upload {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div>
                 <div class="container">
            <div class="form-container">
                <div class="form-header">
                    <h2><i class="fas fa-bicycle"></i> Bike Registration</h2>
                    <p>Register your bike to start renting it out</p>
                </div>

                <div class="row g-3">
                    <!-- Bike Details -->
                    <div class="col-12">
                        <h5 class="mb-3"><i class="fas fa-bicycle"></i> Bike Details</h5>
                    </div>

                    <div class="col-md-6">
                        <label for="txtBikeModel" class="form-label required-field">Bike Model</label>
                        <asp:TextBox ID="txtBikeModel" runat="server" CssClass="form-control" required></asp:TextBox>
                        <div class="invalid-feedback">
                            Please provide a bike model.
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="ddlBikeType" class="form-label required-field">Bike Type</label>
                        <asp:DropDownList ID="ddlBikeType" runat="server" CssClass="form-select" required>
                            <asp:ListItem Value="" Text="Select bike type" Selected="True" />
                            <asp:ListItem Value="mountain" Text="Mountain Bike" />
                            <asp:ListItem Value="road" Text="Road Bike" />
                            <asp:ListItem Value="hybrid" Text="Hybrid Bike" />
                            <asp:ListItem Value="electric" Text="Electric Bike" />
                            <asp:ListItem Value="cruiser" Text="Cruiser Bike" />
                        </asp:DropDownList>
                        <div class="invalid-feedback">
                            Please select a bike type.
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="txtHourlyRate" class="form-label required-field">Hourly Rate (₹)</label>
                        <div class="input-group">
                            <span class="input-group-text">₹</span>
                            <asp:TextBox ID="txtHourlyRate" runat="server" CssClass="form-control" TextMode="Number" min="50" required></asp:TextBox>
                        </div>
                        <div class="invalid-feedback">
                            Please provide a valid hourly rate (minimum ₹50).
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="txtDailyRate" class="form-label required-field">Daily Rate (₹)</label>
                        <div class="input-group">
                            <span class="input-group-text">₹</span>
                            <asp:TextBox ID="txtDailyRate" runat="server" CssClass="form-control" TextMode="Number" min="200" required></asp:TextBox>
                        </div>
                        <div class="invalid-feedback">
                            Please provide a valid daily rate (minimum ₹200).
                        </div>
                    </div>

                    <div class="col-12">
                        <label for="txtBikeDescription" class="form-label">Description</label>
                        <asp:TextBox ID="txtBikeDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Describe your bike's features and condition"></asp:TextBox>
                    </div>

                    <!-- License Verification -->
                    <div class="col-12">
                        <h5 class="mb-3"><i class="fas fa-id-card"></i> License Verification</h5>
                    </div>

                    <div class="col-md-6">
                        <label for="txtLicenseNumber" class="form-label required-field">Driving License Number</label>
                        <asp:TextBox ID="txtLicenseNumber" runat="server" CssClass="form-control" required></asp:TextBox>
                        <div class="invalid-feedback">
                            Please provide your driving license number.
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="txtLicenseExpiry" class="form-label required-field">License Expiry Date</label>
                        <asp:TextBox ID="txtLicenseExpiry" runat="server" CssClass="form-control" TextMode="Date" required></asp:TextBox>
                        <div class="invalid-feedback">
                            Please provide your license expiry date.
                        </div>
                    </div>

                    <div class="col-12 document-upload">
                        <label for="fuDrivingLicense" class="form-label required-field">Driving License Upload</label>
                        <asp:FileUpload ID="fuDrivingLicense" runat="server" CssClass="form-control" accept="image/*,.pdf" required />
                        <div class="invalid-feedback">
                            Please upload your driving license.
                        </div>
                        <div class="mt-2">
                            <img id="licensePreview" class="file-preview" alt="License preview" runat="server" />
                            <div id="pdfPreview" style="display: none;">
                                <i class="fas fa-file-pdf fa-3x text-danger"></i>
                                <p class="small mb-0">PDF Preview</p>
                            </div>
                        </div>
                        <small class="text-muted">Upload a clear photo or scan of your driving license (JPG, PNG or PDF)</small>
                    </div>

                    <div class="col-12 document-upload">
                        <label for="fuBikeImage" class="form-label required-field">Bike Image</label>
                        <asp:FileUpload ID="fuBikeImage" runat="server" CssClass="form-control" accept="image/*" required />
                        <div class="invalid-feedback">
                            Please upload an image of your bike.
                        </div>
                        <div class="mt-2">
                            <img id="bikeImagePreview" class="file-preview" alt="Bike preview" runat="server" />
                        </div>
                        <small class="text-muted">Upload a clear photo showing your bike from multiple angles</small>
                    </div>

                    <!-- Location -->
                    <div class="col-md-6">
                        <label for="ddlLocation" class="form-label required-field">Location</label>
                        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-select" required>
                            <asp:ListItem Value="" Text="Select location" Selected="True" />
                            <asp:ListItem Value="central-park" Text="Central Park" />
                            <asp:ListItem Value="downtown" Text="Downtown" />
                            <asp:ListItem Value="riverside" Text="Riverside" />
                            <asp:ListItem Value="uptown" Text="Uptown" />
                        </asp:DropDownList>
                        <div class="invalid-feedback">
                            Please select a location.
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="txtSpecificLocation" class="form-label">Specific Location (Optional)</label>
                        <asp:TextBox ID="txtSpecificLocation" runat="server" CssClass="form-control" placeholder="e.g., Near Main Gate"></asp:TextBox>
                    </div>

                    <!-- Terms and Conditions -->
                    <div class="col-12">
                        <div class="form-check">
                            <asp:CheckBox ID="cbAgreeTerms" runat="server" CssClass="form-check-input" required />
                            <label class="form-check-label" for="<%= cbAgreeTerms.ClientID %>">
                                I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                            </label>
                            <div class="invalid-feedback">
                                You must agree to the terms and conditions.
                            </div>
                        </div>
                    </div>
                    <center><asp:Label runat="server" ID="lblError"></asp:Label></center>
                    <!-- Submit Button --> 
                    <div class="col-12">
                        <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-primary w-100 py-2" Text="Register Bike" OnClick="btnSubmit_Click"/>
                    </div>
                </div>
            </div>
        </div>

        <!-- Terms Modal -->
        <div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="termsModalLabel">Terms and Conditions</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>Bike Rental Agreement</h6>
                        <p>By registering your bike, you agree to the following terms:</p>
                        <ul>
                            <li>You must provide a valid driving license number and upload a copy</li>
                            <li>You are the legal owner of the bike or have permission to rent it out</li>
                            <li>The bike must be in good working condition</li>
                            <li>You are responsible for any maintenance or repairs needed</li>
                            <li>You must provide accurate information about the bike's condition</li>
                            <li>The platform takes a 15% commission on each rental</li>
                        </ul>
                        <h6>Insurance</h6>
                        <p>Basic insurance is included for all rentals. This covers theft and major damage, but normal wear and tear is not covered.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
        </div>
    </form>

     <!-- Font Awesome for icons -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Image preview functionality for bike image
        document.getElementById('<%= fuBikeImage.ClientID %>').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(event) {
                    const preview = document.getElementById('<%= bikeImagePreview.ClientID %>');
                    preview.src = event.target.result;
                    preview.style.display = 'block';
                }
                reader.readAsDataURL(file);
            }
        });

        // Document preview functionality for driving license
        document.getElementById('<%= fuDrivingLicense.ClientID %>').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                const previewImage = document.getElementById('<%= licensePreview.ClientID %>');
                const previewPDF = document.getElementById('pdfPreview');
                
                if (file.type === 'application/pdf') {
                    previewImage.style.display = 'none';
                    previewPDF.style.display = 'block';
                } else {
                    const reader = new FileReader();
                    reader.onload = function(event) {
                        previewImage.src = event.target.result;
                        previewImage.style.display = 'block';
                        previewPDF.style.display = 'none';
                    }
                    reader.readAsDataURL(file);
                }
            }
        });

        // Form validation
        document.getElementById('<%= form1.ClientID %>').addEventListener('submit', function(event) {
            if (!this.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            
            this.classList.add('was-validated');
        }, false);
    </script>
</body>
</html>
