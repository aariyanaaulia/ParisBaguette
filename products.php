
<?php
session_start();
require_once 'db.php';

// Initialise cart
if (!isset($_SESSION['cart'])) {
    $_SESSION['cart'] = [];
}

// LOGIN INFORMATION
$isLoggedIn = isset($_SESSION['user_id']);
$customerName = $_SESSION['full_name'] ?? '';

// Add product to cart
if (isset($_POST['add_to_cart'])) {

    $product_id = (int)$_POST['product_id'];

    $stmtCart = $conn->prepare(
        "SELECT product_id, product_name, stock, status
         FROM products
         WHERE product_id = ?"
    );

    $stmtCart->bind_param("i", $product_id);
    $stmtCart->execute();

    $selectedProduct = $stmtCart->get_result()->fetch_assoc();
    $stmtCart->close();

    if (!$selectedProduct ||
        $selectedProduct['status'] !== 'available' ||
        (int)$selectedProduct['stock'] <= 0) {

        $_SESSION['cart_message'] =
            "Sorry, this product is unavailable.";

    } else {

        $currentQty = $_SESSION['cart'][$product_id] ?? 0;

        if ($currentQty >= (int)$selectedProduct['stock']) {

            $_SESSION['cart_message'] =
                "Sorry, maximum stock reached.";

        } else {

            $_SESSION['cart'][$product_id] = $currentQty + 1;

            $_SESSION['cart_message'] =
                $selectedProduct['product_name'] .
                " added to your cart!";
        }
    }

    header("Location: products.php");
    exit;
}

// Cart item count
$cartCount = array_sum($_SESSION['cart']);

// Get success message
$cartMessage = $_SESSION['cart_message'] ?? '';
unset($_SESSION['cart_message']);

// Get search and category filters
$search = trim($_GET['search'] ?? '');
$category = (int)($_GET['category'] ?? 0);

// Get categories
$categoryQuery = "SELECT * FROM categories ORDER BY category_name";
$categoryResult = $conn->query($categoryQuery);

// Get products
$sql = "SELECT p.*, c.category_name
        FROM products p
        LEFT JOIN categories c
        ON p.category_id = c.category_id
        WHERE 1=1";

if ($search !== '' && $category > 0) {

    $sql .= " AND p.product_name LIKE ? AND p.category_id = ?";

} elseif ($search !== '') {

    $sql .= " AND p.product_name LIKE ?";

} elseif ($category > 0) {

    $sql .= " AND p.category_id = ?";
}

$sql .= " ORDER BY p.product_name ASC";

$stmt = $conn->prepare($sql);

if ($search !== '' && $category > 0) {

    $keyword = "%" . $search . "%";
    $stmt->bind_param("si", $keyword, $category);

} elseif ($search !== '') {

    $keyword = "%" . $search . "%";
    $stmt->bind_param("s", $keyword);

} elseif ($category > 0) {

    $stmt->bind_param("i", $category);
}

$stmt->execute();
$productResult = $stmt->get_result();

// Escape output safely
function e($value) {
    return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
}
?>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Paris Baguette | Products</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* GENERAL */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    background: #F8F6F1;
    color: #203963;
}

/* NAVIGATION BAR */

.navbar {
    background-color: #203963;
    min-height: 88px;
    padding: 14px 6%;
    display: flex;
    align-items: center;
    box-shadow: 0 3px 14px rgba(20, 37, 65, 0.10);
    position: relative;
    z-index: 1000;
}

.navbar .container-fluid {
    min-height: 58px;
    display: flex;
    align-items: center;
}

.navbar-brand {
    color: #FFFFFF !important;
    font-size: 27px;
    font-weight: 700;
    letter-spacing: 1.3px;
    text-decoration: none;
    line-height: 1;
    margin: 0;
    white-space: nowrap;
}

.navbar-brand:hover {
    color: #D6B77B !important;
}

.navbar-collapse {
    align-items: center;
}

.navbar-nav {
    align-items: center;
    gap: 5px;
}

.navbar .nav-link {
    color: #F7F7F7 !important;
    font-size: 14px;
    font-weight: 500;
    padding: 10px 11px !important;
    margin: 0;
    white-space: nowrap;
    text-decoration: none;
    transition: color 0.2s ease;
    position: relative;
}

.navbar .nav-link:hover,
.navbar .nav-link.active {
    color: #D6B77B !important;
}

.navbar .nav-link.active::after {
    content: "";
    position: absolute;
    left: 11px;
    right: 11px;
    bottom: 3px;
    height: 2px;
    background: #D6B77B;
    border-radius: 2px;
}

.cart-link {
    display: inline-flex;
    align-items: center;
    gap: 7px;
}

.cart-badge {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 21px;
    height: 21px;
    padding: 0 6px;
    background: #C7A56A;
    color: #FFFFFF;
    border-radius: 50px;
    font-size: 11px;
    font-weight: 600;
}

.account-toggle {
    border: 1px solid rgba(214, 183, 123, 0.75);
    border-radius: 6px;
    padding: 9px 14px !important;
    margin-left: 7px !important;
    color: #FFFFFF !important;
}

.account-toggle:hover,
.account-toggle:focus {
    background: #C7A56A;
    border-color: #C7A56A;
    color: #FFFFFF !important;
}

.account-toggle::after {
    margin-left: 8px;
    vertical-align: 0.15em;
}

.account-menu {
    min-width: 205px;
    margin-top: 13px !important;
    padding: 8px;
    border: 0;
    border-radius: 9px;
    box-shadow: 0 10px 30px rgba(20, 37, 65, 0.18);
}

.account-menu .dropdown-item {
    color: #203963;
    font-size: 13px;
    font-weight: 500;
    padding: 10px 12px;
    border-radius: 5px;
}

.account-menu .dropdown-item:hover,
.account-menu .dropdown-item:focus {
    background: #F4EFE5;
    color: #9A733E;
}

.account-menu .dropdown-divider {
    margin: 5px 0;
}

.navbar-toggler {
    border: 1px solid rgba(255,255,255,0.65);
    padding: 7px 10px;
}

.navbar-toggler:focus {
    box-shadow: 0 0 0 0.15rem rgba(214,183,123,0.35);
}

.navbar-toggler-icon {
    filter: brightness(0) invert(1);
}

@media (max-width: 1199px) {
    .navbar {
        padding-left: 4%;
        padding-right: 4%;
    }

    .navbar-brand {
        font-size: 23px;
    }

    .navbar .nav-link {
        font-size: 13px;
        padding-left: 8px !important;
        padding-right: 8px !important;
    }
}

@media (max-width: 991px) {
    .navbar {
        min-height: 78px;
        padding: 12px 5%;
    }

    .navbar-collapse {
        margin-top: 14px;
        padding: 12px 0 5px;
        border-top: 1px solid rgba(255,255,255,0.15);
    }

    .navbar-nav {
        align-items: stretch;
        gap: 2px;
    }

    .navbar .nav-link {
        display: block;
        padding: 10px 4px !important;
    }

    .navbar .nav-link.active::after {
        display: none;
    }

    .account-toggle {
        margin: 5px 0 0 !important;
        display: inline-block !important;
        width: fit-content;
    }

    .account-menu {
        margin-top: 5px !important;
    }
}

/* PAGE HEADER */

.page-header {
    background: linear-gradient(110deg, #F8F6F1, #EEE5D5);
    padding: 75px 10%;
    text-align: center;
}

.section-label {
    color: #B18A51;
    font-size: 12px;
    font-weight: 600;
    letter-spacing: 3px;
    text-transform: uppercase;
    margin-bottom: 15px;
}

.page-header h1 {
    font-size: 42px;
    font-weight: 700;
    margin-bottom: 15px;
}

.page-header p {
    color: #737373;
    font-size: 14px;
    line-height: 1.9;
}

/* PRODUCTS SECTION */

.products-section {
    padding: 65px 10%;
}

/* SEARCH AND FILTER */

.search-box {
    background: #FFFFFF;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 40px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.04);
}

.search-box input,
.search-box select {
    height: 48px;
    border: 1px solid #DDDDDD;
    border-radius: 6px;
    padding: 10px 15px;
    font-family: inherit;
    font-size: 13px;
    width: 100%;
    outline: none;
}

.search-box input:focus,
.search-box select:focus {
    border-color: #203963;
}

.search-btn {
    background: #203963;
    color: #FFFFFF;
    border: none;
    border-radius: 6px;
    height: 48px;
    width: 100%;
    font-size: 13px;
    font-weight: 600;
    transition: 0.3s;
}

.search-btn:hover {
    background: #C7A56A;
}

/* PRODUCT CARDS */

.product-card {
    background: #FFFFFF;
    border-radius: 12px;
    overflow: hidden;
    height: 100%;
    box-shadow: 0 5px 20px rgba(0,0,0,0.04);
    transition: 0.3s;
}

.product-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.09);
}

.product-image {
    width: 100%;
    height: 250px;
    object-fit: cover;
    display: block;
    background: #EEEEEE;
}

.product-info {
    padding: 22px;
}

.product-category {
    color: #B18A51;
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
}

.product-info h5 {
    font-size: 17px;
    font-weight: 600;
    margin: 10px 0;
}

.product-description {
    color: #777777;
    font-size: 12px;
    line-height: 1.8;
    min-height: 45px;
}

.product-price {
    font-size: 20px;
    font-weight: 700;
    margin-top: 20px;
    color: #203963;
}

.stock-status {
    font-size: 11px;
    font-weight: 600;
    margin-top: 12px;
    margin-bottom: 18px;
}

.available {
    color: #25834A;
}

.unavailable {
    color: #C0392B;
}

/* ADD TO CART BUTTON */

.add-cart-btn {
    width: 100%;
    padding: 12px;
    background: #203963;
    color: #FFFFFF;
    border: none;
    border-radius: 6px;
    font-family: inherit;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.add-cart-btn:hover {
    background: #C7A56A;
    color: #203963;
}

.add-cart-btn:disabled {
    background: #CCCCCC;
    color: #666666;
    cursor: not-allowed;
}

/* PRODUCT COUNT */

.product-count {
    font-size: 13px;
    color: #777777;
    margin-bottom: 25px;
}

/* SUCCESS MESSAGE */

.success-message {
    background: #E5F3E9;
    color: #25834A;
    padding: 15px 20px;
    border-radius: 8px;
    margin-bottom: 25px;
    font-size: 13px;
    font-weight: 500;
}

/* EMPTY MESSAGE */

.empty-message {
    background: #FFFFFF;
    padding: 60px 20px;
    text-align: center;
    border-radius: 12px;
    color: #777777;
}

.empty-message h4 {
    color: #203963;
    font-weight: 600;
    margin-bottom: 15px;
}

/* FOOTER */

footer {
    background: #203963;
    color: #FFFFFF;
    padding: 35px 10%;
    text-align: center;
}

footer h4 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 12px;
}

footer p {
    font-size: 12px;
    color: #D5DCE7;
    margin-bottom: 8px;
}

/* RESPONSIVE */

@media (max-width: 768px) {
    .page-header {
        padding: 55px 7%;
    }

    .page-header h1 {
        font-size: 32px;
    }

    .products-section {
        padding: 45px 7%;
    }

    .product-image {
        height: 220px;
    }
}

</style>

</head>

<body>

<!-- NAVIGATION BAR -->
<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.php">PARIS BAGUETTE</a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarMenu"
                aria-controls="navbarMenu"
                aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="index.php">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="about.php">About Us</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="products.php">Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="challenges_customer.php">Challenges</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link cart-link" href="cart.php">
                        Cart <span class="cart-badge"><?= (int)$cartCount ?></span>
                    </a>
                </li>

                <?php if ($isLoggedIn): ?>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle account-toggle"
                           href="#"
                           id="accountDropdown"
                           role="button"
                           data-bs-toggle="dropdown"
                           aria-expanded="false">
                            My Account
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end account-menu"
                            aria-labelledby="accountDropdown">
                            <li><a class="dropdown-item" href="my_profile.php">My Profile</a></li>
                            <li><a class="dropdown-item" href="order_history.php">Order History</a></li>
                            <li><a class="dropdown-item" href="rewards.php">Rewards</a></li>
                            <li><a class="dropdown-item" href="my_rewards.php">My Rewards</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="logout.php">Logout</a></li>
                        </ul>
                    </li>
                <?php else: ?>
                    <li class="nav-item">
                        <a class="nav-link" href="login.php">Login</a>
                    </li>
                <?php endif; ?>
            </ul>
        </div>
    </div>
</nav>


<!-- PAGE HEADER -->

<section class="page-header">

    <div class="section-label">
        FRESHLY BAKED FOR YOU
    </div>

    <h1>Our Products</h1>

    <p>
        Discover our delicious selection of freshly baked bread,
        pastries, cakes, sandwiches and beverages.
    </p>

</section>


<!-- PRODUCTS SECTION -->

<section class="products-section">

    <div class="container-fluid">

        <!-- SUCCESS MESSAGE -->

        <?php if ($cartMessage !== ''): ?>

            <div class="success-message">

                <?php echo e($cartMessage); ?>

                <a href="cart.php"
                   style="color:#203963; font-weight:600; margin-left:8px;">

                    View Cart

                </a>

            </div>

        <?php endif; ?>


        <!-- SEARCH AND CATEGORY FILTER -->

        <form method="GET" action="products.php" class="search-box">

            <div class="row g-3">

                <div class="col-md-6">

                    <input
                        type="text"
                        name="search"
                        placeholder="Search for your favourite products..."
                        value="<?php echo e($search); ?>">

                </div>

                <div class="col-md-4">

                    <select name="category">

                        <option value="0">All Categories</option>

                        <?php while ($cat = $categoryResult->fetch_assoc()): ?>

                            <option
                                value="<?php echo (int)$cat['category_id']; ?>"
                                <?php echo ($category == $cat['category_id']) ? 'selected' : ''; ?>>

                                <?php echo e($cat['category_name']); ?>

                            </option>

                        <?php endwhile; ?>

                    </select>

                </div>

                <div class="col-md-2">

                    <button type="submit" class="search-btn">
                        Search
                    </button>

                </div>

            </div>

        </form>


        <!-- PRODUCT COUNT -->

        <div class="product-count">

            Showing <?php echo $productResult->num_rows; ?> product(s)

        </div>


        <!-- PRODUCT DISPLAY -->

        <div class="row g-4">

            <?php if ($productResult->num_rows > 0): ?>

                <?php while ($product = $productResult->fetch_assoc()): ?>

                    <?php
                    $isAvailable = (
                        $product['status'] === 'available'
                        && (int)$product['stock'] > 0
                    );
                    ?>

                    <div class="col-lg-4 col-md-6">

                        <div class="product-card">

                            <!-- PRODUCT IMAGE -->

                            <img
                                src="<?php echo e($product['image'] ?: 'images/placeholder.png'); ?>"
                                alt="<?php echo e($product['product_name']); ?>"
                                class="product-image"
                                onerror="this.onerror=null; this.src='https://placehold.co/600x400?text=Image+Not+Found';">


                            <!-- PRODUCT INFORMATION -->

                            <div class="product-info">

                                <div class="product-category">

                                    <?php echo e($product['category_name'] ?? 'Other'); ?>

                                </div>

                                <h5>

                                    <?php echo e($product['product_name']); ?>

                                </h5>

                                <p class="product-description">

                                    <?php echo e($product['description']); ?>

                                </p>

                                <div class="product-price">

                                    RM <?php echo number_format((float)$product['price'], 2); ?>

                                </div>


                                <!-- STOCK STATUS -->

                                <div class="stock-status <?php echo $isAvailable ? 'available' : 'unavailable'; ?>">

                                    <?php if ($isAvailable): ?>

                                        Available |
                                        <?php echo (int)$product['stock']; ?> in stock

                                    <?php else: ?>

                                        Currently Unavailable

                                    <?php endif; ?>

                                </div>


                                <!-- ADD TO CART -->

                                <form method="POST" action="products.php">

                                    <input
                                        type="hidden"
                                        name="product_id"
                                        value="<?php echo (int)$product['product_id']; ?>">

                                    <button
                                        type="submit"
                                        name="add_to_cart"
                                        value="1"
                                        class="add-cart-btn"
                                        <?php echo !$isAvailable ? 'disabled' : ''; ?>>

                                        <?php echo $isAvailable ? 'Add to Cart +' : 'Unavailable'; ?>

                                    </button>

                                </form>

                            </div>

                        </div>

                    </div>

                <?php endwhile; ?>


            <?php else: ?>

                <!-- NO PRODUCTS FOUND -->

                <div class="col-12">

                    <div class="empty-message">

                        <h4>No Products Found</h4>

                        <p>
                            Sorry, we couldn't find any products matching your search.
                            Please try another product or category.
                        </p>

                        <a href="products.php"
                           class="btn btn-primary mt-3"
                           style="background:#203963;border:none;">

                            View All Products

                        </a>

                    </div>

                </div>

            <?php endif; ?>

        </div>

    </div>

</section>


<!-- FOOTER -->

<footer>

    <h4>PARIS BAGUETTE</h4>

    <p>A Little Taste of Happiness.</p>

    <p>
        © 2026 Paris Baguette Malaysia. All Rights Reserved.
    </p>

    <p>
        PB SweetQuest | Bakery Experience Beyond Rewards
    </p>

</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>

<?php
$stmt->close();
$conn->close();
?>
