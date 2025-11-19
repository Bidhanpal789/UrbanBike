<%@ Page Language="C#" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="src_payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Progress Steps */
        .progress-steps {
            display: flex;
            justify-content: space-between;
            list-style: none;
            padding: 0;
            margin: 0;
        }
        
        .progress-steps .step {
            position: relative;
            flex: 1;
            text-align: center;
            color: #6c757d;
            font-weight: 500;
        }
        
        .progress-steps .step::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 0;
            width: 100%;
            height: 3px;
            background-color: #e9ecef;
            z-index: 1;
        }
        
        .progress-steps .step.active::before,
        .progress-steps .step.completed::before {
            background-color: #0d6efd;
        }
        
        .progress-steps .step span {
            display: inline-block;
            width: 30px;
            height: 30px;
            line-height: 30px;
            border-radius: 50%;
            background-color: #e9ecef;
            margin-bottom: 5px;
            position: relative;
            z-index: 2;
        }
        
        .progress-steps .step.active span {
            background-color: #0d6efd;
            color: white;
        }
        
        .progress-steps .step.completed span {
            background-color: #198754;
            color: white;
        }
        
        .progress-steps .step:first-child::before {
            width: 50%;
            left: 50%;
        }
        
        .progress-steps .step:last-child::before {
            width: 50%;
            right: 50%;
        }
        
        /* Payment Method Tabs */
        .nav-tabs .nav-link {
            border: none;
            color: #6c757d;
            padding: 10px 15px;
        }
        
        .nav-tabs .nav-link.active {
            color: #0d6efd;
            background-color: transparent;
            border-bottom: 2px solid #0d6efd;
        }
        
        /* Form Styles */
        .form-control:focus {
            box-shadow: none;
            border-color: #86b7fe;
        }
        
        .invalid-feedback {
            display: block;
            color: #dc3545;
        }
        
        /* Card Icons */
        .fa-cc-visa {
            color: #1a1f71;
        }
        
        /* UPI Apps */
        .upi-apps img {
            transition: transform 0.2s;
        }
        
        .upi-apps img:hover {
            transform: scale(1.1);
        }
        
        /* Responsive Adjustments */
        @media (max-width: 992px) {
            .progress-steps .step {
                font-size: 14px;
            }
            
            .progress-steps .step span {
                width: 25px;
                height: 25px;
                line-height: 25px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <main class="container my-5">
            <!-- Progress Steps -->
            <div class="row mb-5">
                <div class="col-12">
                    <ul class="progress-steps">
                        <li class="step completed"><span>1</span> Select Bike</li>
                        <li class="step completed"><span>2</span> Booking Details</li>
                        <li class="step active"><span>3</span> Payment</li>
                        <li class="step"><span>4</span> Confirmation</li>
                    </ul>
                </div>
            </div>

            <div class="row g-4">
                <!-- Booking Summary Column -->
                <div class="col-lg-5">
                    <div class="card border-primary shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="fas fa-receipt me-2"></i>Booking Summary</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex mb-3">
                                <div class="flex-shrink-0">
                                    <asp:Image ID="imgBike" runat="server" CssClass="img-thumbnail" Width="120" ImageUrl="https://via.placeholder.com/120x80?text=Bike+Image" />
                                </div>
                                <div class="flex-grow-1 ms-3">
                                    <h5 class="mt-0"><asp:Label ID="lblBikeModel" runat="server" Text="Mountain Pro X1"></asp:Label></h5>
                                    <p class="text-muted mb-1"><asp:Label ID="lblBikeType" runat="server" Text="Mountain Bike"></asp:Label></p>
                                    <span class="badge bg-success"><asp:Label ID="lblBikeStatus" runat="server" Text="Available"></asp:Label></span>
                                </div>
                            </div>

                            <hr class="my-4">

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <h6 class="text-muted">Pickup</h6>
                                        <p class="mb-0"><i class="fas fa-map-marker-alt text-primary me-2"></i>
                                            <asp:Label ID="lblPickupLocation" runat="server" Text="Downtown Station"></asp:Label>
                                        </p>
                                        <p><i class="far fa-calendar-alt text-primary me-2"></i>
                                            <asp:Label ID="lblStartDate" runat="server" Text="15 Jun 2023, 10:00 AM"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <h6 class="text-muted">Return</h6>
                                        <p class="mb-0"><i class="fas fa-map-marker-alt text-primary me-2"></i>
                                            <asp:Label ID="lblReturnLocation" runat="server" Text="Downtown Station"></asp:Label>
                                        </p>
                                        <p><i class="far fa-calendar-alt text-primary me-2"></i>
                                            <asp:Label ID="lblEndDate" runat="server" Text="15 Jun 2023, 6:00 PM"></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <div class="bg-light p-3 rounded mb-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Subtotal:</span>
                                    <span><asp:Label ID="lblSubtotal" runat="server" Text="₹1,200.00"></asp:Label></span>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Tax (10%):</span>
                                    <span><asp:Label ID="lblTax" runat="server" Text="₹120.00"></asp:Label></span>
                                </div>
                                <div class="d-flex justify-content-between fw-bold">
                                    <span>Total:</span>
                                    <span class="text-primary"><asp:Label ID="lblTotalAmount" runat="server" Text="₹1,320.00"></asp:Label></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Payment Column -->
                <div class="col-lg-7">
                    <div class="card shadow-sm">
                        <div class="card-header bg-white border-bottom">
                            <h5 class="mb-0"><i class="fas fa-credit-card me-2"></i>Payment Method</h5>
                        </div>
                        <div class="card-body">
                            <!-- Payment Method Tabs -->
                            <ul class="nav nav-tabs mb-4" id="paymentMethodTabs" role="tablist">
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link active" id="card-tab" data-bs-toggle="tab" 
                                        data-bs-target="#card" type="button" role="tab">
                                        <i class="far fa-credit-card me-1"></i> Card
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="upi-tab" data-bs-toggle="tab" 
                                        data-bs-target="#upi" type="button" role="tab">
                                        <i class="fas fa-mobile-alt me-1"></i> UPI
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="wallet-tab" data-bs-toggle="tab" 
                                        data-bs-target="#wallet" type="button" role="tab">
                                        <i class="fas fa-wallet me-1"></i> Wallet
                                    </button>
                                </li>
                            </ul>

                            <!-- Tab Contents -->
                            <div class="tab-content" id="paymentMethodContent">
                                <!-- Card Payment -->
                                <div class="tab-pane fade show active" id="card" role="tabpanel">
                                    <div class="mb-3">
                                        <label class="form-label">Card Number</label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control" 
                                                placeholder="1234 5678 9012 3456" MaxLength="19"></asp:TextBox>
                                            <span class="input-group-text"><i class="fab fa-cc-visa"></i></span>
                                        </div>
                                        <asp:RequiredFieldValidator ID="rfvCardNumber" runat="server" 
                                            ControlToValidate="txtCardNumber" ErrorMessage="Required" 
                                            CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>

                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label">Expiry Date</label>
                                            <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" 
                                                placeholder="MM/YY" MaxLength="5"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvExpiry" runat="server" 
                                                ControlToValidate="txtExpiry" ErrorMessage="Required" 
                                                CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">CVV</label>
                                            <div class="input-group">
                                                <asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" 
                                                    placeholder="•••" MaxLength="3" TextMode="Password"></asp:TextBox>
                                                <span class="input-group-text"><i class="fas fa-question-circle" 
                                                    data-bs-toggle="tooltip" title="3-digit code on back of card"></i></span>
                                            </div>
                                            <asp:RequiredFieldValidator ID="rfvCVV" runat="server" 
                                                ControlToValidate="txtCVV" ErrorMessage="Required" 
                                                CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="mb-3 mt-3">
                                        <label class="form-label">Cardholder Name</label>
                                        <asp:TextBox ID="txtCardName" runat="server" CssClass="form-control" 
                                            placeholder="Name on card"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvCardName" runat="server" 
                                            ControlToValidate="txtCardName" ErrorMessage="Required" 
                                            CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>

                                    <div class="form-check">
                                        <asp:CheckBox ID="cbSaveCard" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label" for="<%= cbSaveCard.ClientID %>">
                                            Save card for future payments
                                        </label>
                                    </div>
                                </div>

                                <!-- UPI Payment -->
                                <div class="tab-pane fade" id="upi" role="tabpanel">
                                    <div class="text-center mb-4">
                                        <p>Pay using any UPI app</p>
                                        <div class="d-flex justify-content-center gap-3 mb-3 upi-apps">
                                            <img src="https://via.placeholder.com/60x60?text=GPay" alt="Google Pay" width="60">
                                            <img src="https://via.placeholder.com/60x60?text=PhonePe" alt="PhonePe" width="60">
                                            <img src="https://via.placeholder.com/60x60?text=Paytm" alt="Paytm" width="60">
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">UPI ID</label>
                                        <asp:TextBox ID="txtUPIID" runat="server" CssClass="form-control" 
                                            placeholder="yourname@upi"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvUPIID" runat="server" 
                                            ControlToValidate="txtUPIID" ErrorMessage="Required" 
                                            CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>

                                <!-- Wallet Payment -->
                                <div class="tab-pane fade" id="wallet" role="tabpanel">
                                    <div class="alert alert-info">
                                        <i class="fas fa-info-circle me-2"></i>
                                        Your current wallet balance: 
                                        <strong><asp:Label ID="lblWalletBalance" runat="server" Text="₹1,250.00"></asp:Label></strong>
                                    </div>

                                    <div class="form-check mb-3">
                                        <%--<asp:RadioButton ID="rbFullWallet" runat="server" CssClass="form-check-input" 
                                            GroupName="walletOption" Checked="true" AutoPostBack="true"
                                            OnCheckedChanged="WalletOption_Changed" />--%>
                                        <label class="form-check-label">
                                            Pay full amount from wallet
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <%--<asp:RadioButton ID="rbPartialWallet" runat="server" CssClass="form-check-input" 
                                            GroupName="walletOption" AutoPostBack="true"
                                            OnCheckedChanged="WalletOption_Changed" />--%>
                                        <label class="form-check-label">
                                            Partial payment (₹<asp:TextBox ID="txtPartialAmount" runat="server" 
                                                CssClass="form-control d-inline-block ms-2" style="width: 100px;" 
                                                Enabled="false"></asp:TextBox>)
                                        </label>
                                        <asp:RequiredFieldValidator ID="rfvPartialAmount" runat="server" 
                                            ControlToValidate="txtPartialAmount" ErrorMessage="Required" 
                                            CssClass="invalid-feedback d-block" Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>

                            <hr class="my-4">

                            <!-- Terms and Conditions -->
                            <div class="form-check mb-4">
                                <asp:CheckBox ID="cbTerms" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label" for="<%= cbTerms.ClientID %>">
                                    I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                                </label>
                                <%--<asp:CustomValidator ID="cvTerms" runat="server" 
                                    ErrorMessage="You must accept terms and conditions" 
                                    CssClass="invalid-feedback d-block" Display="Dynamic"
                                    OnServerValidate="cvTerms_ServerValidate"></asp:CustomValidator>--%>
                            </div>

                            <!-- Payment Button -->
                            <asp:Button ID="btnConfirmPayment" runat="server" Text="Pay Now" 
                                CssClass="btn btn-primary btn-lg w-100 py-3" 
                                 />
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Terms Modal -->
        <div class="modal fade" id="termsModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Terms and Conditions</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>Bike Rental Agreement</h6>
                        <p>By proceeding with this payment, you agree to the following terms:</p>
                        <ul>
                            <li>The bike must be returned in the same condition as when rented</li>
                            <li>You are responsible for any damages during the rental period</li>
                            <li>Late returns will incur additional charges</li>
                            <li>Helmets and safety gear are provided and must be used</li>
                            <li>Rental insurance is optional but recommended</li>
                        </ul>
                        <h6>Cancellation Policy</h6>
                        <p>Cancellations made more than 24 hours before pickup will receive a full refund. Cancellations within 24 hours will be charged 50% of the rental fee.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Client-side script for formatting and tooltips
        document.addEventListener('DOMContentLoaded', function() {
            // Initialize tooltips
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                return new bootstrap.Tooltip(tooltipTriggerEl);
            });
            
            // Card number formatting
            document.getElementById('<%= txtCardNumber.ClientID %>').addEventListener('input', function(e) {
                let value = this.value.replace(/\s+/g, '');
                if (value.length > 0) {
                    value = value.match(new RegExp('.{1,4}', 'g')).join(' ');
                }
                this.value = value;
            });
            
            // Expiry date formatting
            document.getElementById('<%= txtExpiry.ClientID %>').addEventListener('input', function (e) {
                let value = this.value.replace(/\D/g, '');
                if (value.length > 2) {
                    value = value.substring(0, 2) + '/' + value.substring(2, 4);
                }
                this.value = value;
            });
        });
    </script>
</body>
</html>