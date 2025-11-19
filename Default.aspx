
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Urban Bike - Motorcycle Rentals</title>
    <link rel="icon" type="image/x-icon" href="assets/svg/logo.svg"/>
    <link href="assets/css/bootstrap.min.css" rel="stylesheet" />
    <link href="assets/css/custom.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <meta name="description" content="Rent premium motorcycles for your urban adventures. Flexible rental options for all rider levels." />
    <meta name="keywords" content="motorcycle rental, bike rental, urban biking, scooter rental, adventure bikes" />
    <meta name="author" content="Urban Bike" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta charset="UTF-8" />
</head>

<body data-bs-spy="scroll" data-bs-target="#navbar-example2">
    <!-- Preloader -->
    <%--<div id="preloader">
        <div class="loader"></div>
    </div>--%>

    <form id="form1" runat="server">    
        <header>
            <!-- Main Navigation with ScrollSpy -->
            <nav id="navbar-example2" class="navbar navbar-expand-lg fixed-top navbar-transparent">
                <div class="container">
                    <a class="navbar-brand" href="Default.aspx">
                        <img src="assets/svg/logo.svg" alt="Urban Bike Logo" class="img-fluid text-white" style="height: 3rem" />
                    </a>
                    <button class="navbar-toggler border border-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <i class="bi bi-list text-light"></i>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                            <li class="nav-item text-primary">
                                <a class="nav-link text-light" href="#Home">Home</a>
                            </li>
                            <li class="nav-item ">
                                <a class="nav-link text-light" href="#Fleet">Our Fleet</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-light" href="#Pricing">Pricing</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-light" href="#About">About</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-light" href="#Contact">Contact</a>
                            </li>
                        </ul>
                        <div class="d-flex">
                            <a href="../src/Login.aspx" class="btn btn-outline-warning me-2">Login</a>
                            <a href="../src/Register.aspx" class="btn btn-primary">Register</a>
                        </div>
                    </div>
                </div>
            </nav>
        </header>

        <main>
            <!-- Hero Section -->
            <section id="Home" title="Home" class="d-flex align-items-center hero-bike-bg">
                <div class="container">
                    <div class="row justify-content-center">
                        <div class="col-lg-6 text-center">
                            <h1 class="display-4 mb-4 text-primary fw-bold fst-italic">Ride the City with Urban Bike</h1>
                            <p class="lead mb-5 text-warning-emphasis">Premium motorcycles for your urban adventures. Rent by hour, day or week.</p>
                            <div class="d-grid gap-3 d-sm-flex justify-content-sm-center">
                                <a href="#Fleet" class="btn btn-light btn-lg px-4 gap-3">Browse Bikes</a>
                                <a href="../src/Login.aspx" class="btn btn-warning btn-lg px-4">Book Now</a>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Fleet Section -->
            <section id="Fleet" class="py-5 py-sm-0 bg-light">
                <div class="container">
                    <div class="text-center mb-5">
                        <h2 class="fw-bold">Our Motorcycle Fleet</h2>
                        <p class="lead text-muted">Choose from our premium selection of bikes</p>
                    </div>
                    <div class="row g-4">
                        <div class="col-md-4">
                            <div class="card h-100">
                                <img src="https://www.thesun.co.uk/wp-content/uploads/2024/05/zero-motorycles-898613437.jpg?strip=all&w=960" class="card-img-top" alt="Sport Bike"/>
                                <div class="card-body text-center">
                                    <h3 class="h4">Sport Bikes</h3>
                                    <p>High-performance machines for thrill-seekers</p>
                                    <a href="#" class="btn btn-outline-primary">View Models</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card h-100">
                                <img src="https://media.istockphoto.com/id/1021758482/photo/couple-of-bikers-in-helmets-riding-classical-motorcycle-on-country-road.jpg?s=612x612&w=0&k=20&c=ynvRCqJteOZyNYbdjIoD8Tj7SgF_kZyMUvEiE8JW_9A=" class="card-img-top" alt="Cruiser">
                                <div class="card-body text-center">
                                    <h3 class="h4">Cruisers</h3>
                                    <p>Comfortable rides for city exploration</p>
                                    <a href="#" class="btn btn-outline-primary">View Models</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card h-100">
                                <img src="https://media.istockphoto.com/id/967268128/photo/young-tourists-couple-riding-vintage-scooter-in-european-town.jpg?s=612x612&w=0&k=20&c=vHb1RsntuW_Fh0zuHbJcR7Vbu1Pgt2CXD3gfNYBxWNI=" class="card-img-top" alt="Scooter"/>
                                <div class="card-body text-center">
                                    <h3 class="h4">Scooters</h3>
                                    <p>Economical and easy to ride</p>
                                    <a href="#" class="btn btn-outline-primary">View Models</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Pricing Section -->
            <section id="Pricing" class="py-5">
                <div class="container">
                    <div class="text-center mb-5">
                        <h2 class="fw-bold">Simple Pricing</h2>
                        <p class="lead text-muted">Flexible options for every rider</p>
                    </div>
                    <div class="row g-4">
                        <div class="col-md-4">
                            <div class="card pricing-card text-center h-100">
                                <div class="card-header py-3">
                                    <h3 class="h4">Hourly</h3>
                                </div>
                                <div class="card-body">
                                    <h4 class="card-title pricing-card-title">₹750<small class="text-muted">/hour</small></h4>
                                    <ul class="list-unstyled mt-3 mb-4">
                                        <li>Perfect for quick trips</li>
                                        <li>Fuel included</li>
                                        <li>Basic insurance</li>
                                        <li>24/7 roadside assistance</li>
                                    </ul>
                                    <a href="../src/Login.aspx" class="btn btn-outline-primary">Book Now</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card pricing-card text-center h-100">
                                <div class="card-header py-3 bg-primary text-white">
                                    <h3 class="h4">Daily</h3>
                                </div>
                                <div class="card-body">
                                    <h4 class="card-title pricing-card-title">₹1750<small class="text-muted">/day</small></h4>
                                    <ul class="list-unstyled mt-3 mb-4">
                                        <li>Best value for full-day rides</li>
                                        <li>Fuel included</li>
                                        <li>Premium insurance</li>
                                        <li>24/7 roadside assistance</li>
                                    </ul>
                                    <a href="#" class="btn btn-primary">Book Now</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card pricing-card text-center h-100">
                                <div class="card-header py-3">
                                    <h3 class="h4">Weekly</h3>
                                </div>
                                <div class="card-body">
                                    <h4 class="card-title pricing-card-title">₹5000<small class="text-muted">/week</small></h4>
                                    <ul class="list-unstyled mt-3 mb-4">
                                        <li>Ideal for extended trips</li>
                                        <li>Fuel included</li>
                                        <li>Premium insurance</li>
                                        <li>Free helmet rental</li>
                                    </ul>
                                    <a href="#" class="btn btn-outline-primary">Book Now</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- About Section -->
            <section id="About" class="py-5 py-sm-0 bg-light">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col-lg-6">
                            <h2 class="fw-bold mb-4">About Urban Bike</h2>
                            <p class="lead">Ride more. Worry less.</p>
                            <p>Urban Bike was founded by passionate riders who wanted to make motorcycle rentals accessible, affordable and hassle-free. We believe everyone should experience the freedom of riding without the commitment of ownership.</p>
                            <p>Our mission is to provide well-maintained, premium motorcycles with transparent pricing and excellent customer service.</p>
                            <asp:HyperLink ID="lnkContact" runat="server" CssClass="btn btn-outline-primary" NavigateUrl="#Contact">
                                <i class="fas fa-envelope me-1"></i>Contact Us
                            </asp:HyperLink>
                        </div>
                        <div class="col-lg-6">
                            <img src="https://images.unsplash.com/photo-1591637333184-19aa84b3e01f" alt="Urban Bike team" class="img-fluid rounded shadow" />
                        </div>
                    </div>
                </div>
            </section>

            <!-- Contact Section -->
            <section id="Contact" class="contact-section">
                <div class="container">
                    <div class="text-center mb-5">
                        <h2 class="fw-bold">Contact Us</h2>
                        <p class="lead text-muted">Have questions? We're here to help!</p>
                    </div>

                    <div class="row g-4">
                        <!-- Contact Info -->
                        <div class="col-lg-4">
                            <div class="contact-card card h-100 p-4">
                                <div class="card-body">
                                    <h3 class="h4 mb-4">Get In Touch</h3>

                                    <div class="d-flex mb-4">
                                        <i class="fas fa-map-marker-alt contact-icon"></i>
                                        <div>
                                            <h4 class="h6 mb-1">Address</h4>
                                            <p class="mb-0">
                                                123 Rider's Lane<br />
                                                Downtown, City 10001
                                            </p>
                                        </div>
                                    </div>

                                    <div class="d-flex mb-4">
                                        <i class="fas fa-envelope contact-icon"></i>
                                        <div>
                                            <h4 class="h6 mb-1">Email</h4>
                                            <p class="mb-0">info@urbanbike.com</p>
                                        </div>
                                    </div>

                                    <div class="d-flex">
                                        <i class="fas fa-phone-alt contact-icon"></i>
                                        <div>
                                            <h4 class="h6 mb-1">Phone</h4>
                                            <p class="mb-0">+1 (555) 123-4567</p>
                                        </div>
                                    </div>

                                    <hr class="my-4" />

                                    <h4 class="h6 mb-3">Follow Our Rides</h4>
                                    <div class="d-flex">
                                        <a href="#" class="btn btn-outline-primary btn-sm rounded-circle me-2"><i class="fab fa-facebook-f"></i></a>
                                        <a href="#" class="btn btn-outline-primary btn-sm rounded-circle me-2"><i class="fab fa-instagram"></i></a>
                                        <a href="#" class="btn btn-outline-primary btn-sm rounded-circle me-2"><i class="fab fa-twitter"></i></a>
                                        <a href="#" class="btn btn-outline-primary btn-sm rounded-circle"><i class="fab fa-youtube"></i></a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Contact Form -->
                        <div class="col-lg-8">
                            <div class="contact-card card h-100 p-4">
                                <div class="card-body">
                                    <h3 class="h4 mb-4">Send Us a Message</h3>

                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label for="txtName" class="form-label">Your Name</label>
                                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your name" />
                                        </div>

                                        <div class="col-md-6">
                                            <label for="txtEmail" class="form-label">Email Address</label>
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                                TextMode="Email" placeholder="Enter your email" />
                                        </div>

                                        <div class="col-12">
                                            <label for="txtSubject" class="form-label">Subject</label>
                                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="What's this about?" />
                                        </div>

                                        <div class="col-12">
                                            <label for="txtMessage" class="form-label">Message</label>
                                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control"
                                                TextMode="MultiLine" Rows="5" placeholder="Your message here..." />
                                        </div>

                                        <div class="col-12">
                                            <asp:Button ID="btnSend" runat="server" Text="Send Message"
                                                CssClass="btn btn-primary"/>
                                        </div>

                                        <div class="col-12">
                                            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success mt-3">
                                                <i class="fas fa-check-circle me-2"></i>
                                                <asp:Literal ID="litSuccessMessage" runat="server" />
                                            </asp:Panel>
                                            <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger mt-3">
                                                <i class="fas fa-exclamation-circle me-2"></i>
                                                <asp:Literal ID="litErrorMessage" runat="server" />
                                            </asp:Panel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </main>

        <footer class="bg-dark text-white pt-5">
            <div class="container text-center text-md-start">
                <div class="row text-center text-md-start">
                    <!-- About -->
                    <div class="col-md-3 col-lg-3 col-xl-3 mx-auto mt-3">
                        <h6 class="text-uppercase mb-4 font-weight-bold text-warning">Urban Bike Rentals</h6>
                        <p class="text-justify">
                            Premium motorcycle rentals for urban adventures. Ride more, worry less with our flexible rental options.
                        </p>
                    </div>

                    <!-- Useful Links -->
                    <div class="col-md-2 col-lg-2 col-xl-2 mx-auto mt-3">
                        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Quick Links</h5>
                        <a href="#Home" class="text-white text-decoration-none">Home</a><br />
                        <a href="#Fleet" class="text-white text-decoration-none">Our Fleet</a><br />
                        <a href="#Pricing" class="text-white text-decoration-none">Pricing</a><br />
                        <a href="#Contact" class="text-white text-decoration-none">Contact</a>
                    </div>

                    <!-- Contact -->
                    <div class="col-md-4 col-lg-3 col-xl-3 mx-auto mt-3">
                        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Contact</h5>
                        <span><i class="fas fa-map-marker me-2"></i>Downtown, City 10001</span><br />
                        <span><i class="fas fa-envelope me-2"></i>info@urbanbike.com</span><br />
                        <span><i class="fas fa-phone me-2"></i>+1 (555) 123-4567</span>
                    </div>

                    <!-- Social -->
                    <div class="col-md-3 col-lg-4 col-xl-3 mx-auto mt-3">
                        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Follow Our Rides</h5>
                        <a href="#" class="text-white me-3"><i class="fab fa-facebook-f fa-lg"></i></a>
                        <a href="#" class="text-white me-3"><i class="fab fa-instagram fa-lg"></i></a>
                        <a href="#" class="text-white me-3"><i class="fab fa-twitter fa-lg"></i></a>
                        <a href="#" class="text-white"><i class="fab fa-youtube fa-lg"></i></a>
                    </div>
                </div>

                <hr class="mb-4" />

                <!-- Copyright -->
                <div class="row align-items-center">
                    <div class="col-md-7 col-lg-8">
                        <p class="text-white">&copy; 2025 Urban Bike Rentals — All Rights Reserved.</p>
                    </div>
                    <div class="col-md-5 col-lg-4">
                        <span class="text-white fs-7">Version: 1.0.0</span>
                    </div>
                </div>
            </div>
        </footer>
    </form>

    <%--Bootstrap JS--%>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.min.js" integrity="sha384-RuyvpeZCxMJCqVUGFI0Do1mQrods/hhxYlcVfGPOfQtPJh0JCw12tUAZ/Mv10S7D" crossorigin="anonymous"></script>

    <script>
        // Preloader
        window.addEventListener('load', function () {
            const preloader = document.getElementById('preloader');
            if (preloader) {
                setTimeout(function () {
                    preloader.style.opacity = '0';
                    setTimeout(function () {
                        preloader.style.display = 'none';
                    }, 500);
                }, 1000);
            }
        });

        // Navbar scroll effect
        window.addEventListener('scroll', function () {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('bg-primary', 'shadow-sm');
                navbar.classList.remove('navbar-transparent');
                navbar.querySelectorAll('.nav-link').forEach(link => {
                    link.classList.remove('text-light');
                    link.classList.add('text-light');
                });
            } else {
                navbar.classList.remove('bg-primary', 'shadow-sm');
                navbar.classList.add('navbar-transparent');
                navbar.querySelectorAll('.nav-link').forEach(link => {
                    link.classList.add('text-light');
                    link.classList.remove('text-dark');
                });
            }
        });

        // Initialize ScrollSpy
        var scrollSpy = new bootstrap.ScrollSpy(document.body, {
            target: '#navbar-example2'
        });

        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const targetId = this.getAttribute('href');
                if (targetId === '#') return;

                const targetElement = document.querySelector(targetId);
                if (targetElement) {
                    window.scrollTo({
                        top: targetElement.offsetTop - 70,
                        behavior: 'smooth'
                    });
                }
            });
        });

        // Update document title based on current section
        window.addEventListener('scroll', () => {
            const sections = document.querySelectorAll('section');
            sections.forEach(sec => {
                const top = window.scrollY;
                const offset = sec.offsetTop - 100;
                const height = sec.offsetHeight;
                const id = sec.getAttribute('id');

                if (top >= offset && top < offset + height) {
                    document.title = `${id.charAt(0).toUpperCase() + id.slice(1)} | Urban Bike`;
                }
            });
        });
    </script>
</body>
</html>