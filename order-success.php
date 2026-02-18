<?php
include_once('config/constants.php');


$food    = $_SESSION['food'] ?? 'N/A';
$total   = $_SESSION['total'] ?? 0;
$payment = $_SESSION['payment'] ?? 'Not Selected';
?>

<link rel="stylesheet" href="css/order-flow.css">


<div class="success-page">
    <div class="success-box">
        <div class="checkmark"></div>

        <h1>Congratulations!</h1>
        <p>Your order has been confirmed successfully</p>

        <div class="order-summary">
    <p><strong>Food:</strong> <?php echo htmlspecialchars($food); ?></p>
<p><strong>Total Paid:</strong> ₹<?php echo number_format($total, 2); ?></p>
<p><strong>Payment Method:</strong> <?php echo htmlspecialchars($payment); ?></p>

</div>


        <a href="foods.php">Order More</a>
    </div>
</div>
