<?php
include_once('config/constants.php');

if(isset($_POST['food'])){
    $_SESSION['food']  = $_POST['food'];
    $_SESSION['price'] = $_POST['price'];
    $_SESSION['qty']   = $_POST['qty'];
}

$food  = $_SESSION['food'] ?? '';
$price = $_SESSION['price'] ?? 0;
$qty   = $_SESSION['qty'] ?? 1;

if(empty($food)){
    header("Location: foods.php");
    exit();
}
?>

<link rel="stylesheet" href="css/order-flow.css">

<div class="checkout-wrapper">
    <div class="checkout-card">
        <h2>Delivery Details</h2>

        <form method="post" action="payment.php">

            <div class="form-group">
                <label>Food</label>
                <input type="text" value="<?php echo htmlspecialchars($food); ?>" readonly>
            </div>

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="customer_name" required>
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="customer_contact" required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <textarea name="customer_address" required></textarea>
            </div>

            <div class="form-group">
                <label>Quantity</label>
                <input type="number" name="qty" value="<?php echo $qty; ?>" min="1" required>
            </div>

            <button type="submit" class="btn-next">
                Proceed to Payment →
            </button>

        </form>
    </div>
</div>
