<?php
include_once('config/constants.php');

if(!isset($_SESSION['food'])){
    header("Location: checkout.php");
    exit();
}

$food  = $_SESSION['food'];
$price = $_SESSION['price'];

$customer_name    = $_POST['customer_name'] ?? '';
$customer_contact = $_POST['customer_contact'] ?? '';
$customer_address = $_POST['customer_address'] ?? '';
$qty              = $_POST['qty'] ?? 1;

$total = $price * $qty;

if(isset($_POST['confirm_order'])){

    $payment_method = $_POST['payment'];
    $order_date = date("Y-m-d H:i:s");
    $status = "Ordered";
    $u_id = $_SESSION['u_id'];

    $sql = "INSERT INTO tbl_order SET
        food='$food',
        price='$price',
        qty='$qty',
        total='$total',
        order_date='$order_date',
        status='$status',
        customer_name='$customer_name',
        customer_contact='$customer_contact',
        customer_address='$customer_address',
        payment_method='$payment_method',
        u_id='$u_id'
    ";

    $res = mysqli_query($conn, $sql);

    if($res){
        $_SESSION['total'] = $total;
        $_SESSION['payment'] = $payment_method;
        header("Location: order-success.php");
        exit();
    } else {
        die(mysqli_error($conn));
    }
}
?>

<link rel="stylesheet" href="css/order-flow.css">

<div class="container">
<h2>Payment</h2>

<div class="summary">
    <p><b>Food:</b> <?php echo htmlspecialchars($food); ?></p>
    <p><b>Quantity:</b> <?php echo $qty; ?></p>
    <p><b>Total:</b> ₹<?php echo number_format($total, 2); ?></p>
</div>

<form method="POST">

<input type="hidden" name="customer_name" value="<?php echo $customer_name; ?>">
<input type="hidden" name="customer_contact" value="<?php echo $customer_contact; ?>">
<input type="hidden" name="customer_address" value="<?php echo $customer_address; ?>">
<input type="hidden" name="qty" value="<?php echo $qty; ?>">

<label>
<input type="radio" name="payment" value="UPI" required> UPI
</label><br><br>

<label>
<input type="radio" name="payment" value="COD"> Cash on Delivery
</label><br><br>

<input type="submit" name="confirm_order" value="Confirm Order">

</form>
</div>
