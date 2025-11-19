<%@ Page Language="C#" AutoEventWireup="true" CodeFile="forgotpass.aspx.cs" Inherits="src_forgotpass" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

  <style>
        :root {
            --primary: #4361ee;
            --primary-light: #e0e7ff;
            --success: #10b981;
        }
        
        .forgot-password-modal .modal-content {
            border-radius: 12px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .forgot-password-modal .modal-header {
            border-bottom: none;
            padding-bottom: 0;
        }
        
        .forgot-password-modal .modal-title {
            font-weight: 600;
        }
        
        .forgot-password-modal .btn-close {
            font-size: 0.75rem;
        }
        
        .forgot-password-modal .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 0.25rem var(--primary-light);
        }
        
        .forgot-password-modal .btn-primary {
            background-color: var(--primary);
            border-color: var(--primary);
        }
        
        .forgot-password-modal .btn-primary:hover {
            background-color: #3a56d4;
            border-color: #3a56d4;
        }
        
        .success-message {
            display: none;
            background-color: #ecfdf5;
            color: var(--success);
            border-radius: 8px;
        }
        
        .forgot-link {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            cursor: pointer;
        }
        
        .forgot-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body class="d-flex align-items-center">
    <form id="form1" runat="server">
                 <!-- Sample Login Page Content (for demo purposes) -->
        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    <div class="card shadow-sm">
                        <div class="card-body p-4 p-md-5">
                            <h2 class="text-center mb-4">Sign In</h2>
                            <div>
                                <div class="mb-3">
                                    <label for="loginEmail" class="form-label">Email address</label>
                                    <asp:TextBox runat="server" ID="loginEmail" CssClass="form-control" TextMode="Email" placeholder="name@example.com"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label for="loginPassword" class="form-label">Password</label>
                                    <asp:TextBox runat="server" ID="loginPassword" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                                </div>
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <div class="form-check">
                                        <asp:CheckBox runat="server" ID="rememberMe" CssClass="form-check-input" />
                                        <label class="form-check-label" for="rememberMe">Remember me</label>
                                    </div>
                                    <a href="#" class="forgot-link" data-bs-toggle="modal" data-bs-target="#forgotPasswordModal">
                                        Forgot password?
                                    </a>
                                </div>
                                <asp:Button runat="server" ID="btnSignIn" CssClass="btn btn-primary w-100" Text="Sign In" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Forgot Password Modal -->
        <div class="modal fade forgot-password-modal" id="forgotPasswordModal" tabindex="-1" aria-labelledby="forgotPasswordModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="forgotPasswordModalLabel">Forgot your password?</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-success success-message mb-4" id="successMessage" runat="server" visible="false">
                            <i class="fas fa-check-circle me-2"></i>
                            <span id="successText" runat="server">Password reset link sent to your email!</span>
                        </div>
                        
                        <p class="text-muted mb-4">Enter your email address and we'll send you a link to reset your password.</p>
                        
                        <div id="forgotPasswordForm" runat="server">
                            <div class="mb-3">
                                <label for="forgotEmail" class="form-label">Email address</label>
                                <asp:TextBox runat="server" ID="forgotEmail" CssClass="form-control" TextMode="Email" placeholder="you@example.com" required></asp:TextBox>
                                <div class="invalid-feedback">Please provide a valid email.</div>
                            </div>
                            
                            <%--<asp:Button runat="server" ID="btnSendResetLink" CssClass="btn btn-primary w-100" 
                                Text="Send Reset Link" OnClick="btnSendResetLink_Click" 
                                OnClientClick="showLoading(); return true;" />--%>
                        </div>
                    </div>
                    <div class="modal-footer justify-content-center">
                        <p class="text-muted mb-0">Remember your password? <a href="#" data-bs-dismiss="modal" class="forgot-link">Sign in</a></p>
                    </div>
                </div>
            </div>
        </div>
    </form>

 <!-- Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function showLoading() {
            var btn = document.getElementById('<%= btnSendResetLink.ClientID %>');
            btn.disabled = true;
            btn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Sending...';
        }

        // Re-enable button if validation fails
        document.addEventListener('DOMContentLoaded', function () {
            var forgotForm = document.getElementById('<%= forgotPasswordForm.ClientID %>');
            var forgotEmail = document.getElementById('<%= forgotEmail.ClientID %>');
            
            forgotEmail.addEventListener('invalid', function() {
                var btn = document.getElementById('<%= btnSendResetLink.ClientID %>');
                btn.disabled = false;
                btn.innerHTML = 'Send Reset Link';
            });

            forgotEmail.addEventListener('input', function () {
                if (this.validity.valid) {
                    this.classList.remove('is-invalid');
                } else {
                    this.classList.add('is-invalid');
                }
            });
        });
    </script>
</body>
</html>
