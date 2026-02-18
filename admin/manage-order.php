<?php 
include_once('../config/constants.php');

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Order</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table th, table td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
        table th {
            background-color: #f4f4f4;
        }
        .status-ordered {
            color: orange;
            font-weight: bold;
        }
        .status-delivered {
            color: green;
            font-weight: bold;
        }
        .status-cancelled {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>

<h2>Manage Orders</h2>

<table>
    <tr>
        <th>SN</th>
        <th>Food</th>
        <th>Price</th>
        <th>Qty</th>
        <th>Total</th>
        <th>Order Date</th>
        <th>Status</th>
        <th>Customer</th>
        <th>Payment</th>
        <th>Action</th>
    </tr>

    <?php
    $sql = "SELECT * FROM tbl_order ORDER BY id DESC";
$res = mysqli_query($conn, $sql) or die(mysqli_error($conn));

    if($res == true){
        $sn = 1;

        while($row = mysqli_fetch_assoc($res)){
            $id = $row['id'];
            $food = $row['food'];
            $price = $row['price'];
            $qty = $row['qty'];
            $total = $row['total'];
            $order_date = $row['order_date'];
            $status = $row['status'];
            $customer_name = $row['customer_name'];
            $payment_method = $row['payment_method'];
            ?>
            
            <tr>
                <td><?php echo $sn++; ?></td>
                <td><?php echo $food; ?></td>
                <td>₹<?php echo $price; ?></td>
                <td><?php echo $qty; ?></td>
                <td>₹<?php echo $total; ?></td>
                <td><?php echo $order_date; ?></td>

                <td>
                    <?php 
                        // 🔒 STATUS CONDITIONS (UNCHANGED LOGIC)
                        if($status == "Ordered"){
                            echo "<span class='status-ordered'>$status</span>";
                        }
                        elseif($status == "Delivered"){
                            echo "<span class='status-delivered'>$status</span>";
                        }
                        elseif($status == "Cancelled"){
                            echo "<span class='status-cancelled'>$status</span>";
                        }
                    ?>
                </td>

                <td><?php echo $customer_name; ?></td>
                <td><?php echo $payment_method; ?></td>

                <td>
                    <a href="update-order.php?id=<?php echo $id; ?>">Update Order</a>
                </td>
            </tr>

            <?php
        }
    }
    ?>

</table>

</body>
</html>
