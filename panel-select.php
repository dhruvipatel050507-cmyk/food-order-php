<?php
include_once('config/constants.php');
?>

<!DOCTYPE html>
<html>
<head>
    <title>Food Order System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body{
            height:100vh;
            background: linear-gradient(135deg,#141E30,#243B55);
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .container{
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(15px);
            padding:60px;
            border-radius:20px;
            text-align:center;
            box-shadow:0 20px 40px rgba(0,0,0,0.4);
            color:white;
            width:420px;
        }

        .container h1{
            margin-bottom:10px;
            font-size:30px;
            letter-spacing:1px;
        }

        .container p{
            margin-bottom:40px;
            font-size:14px;
            opacity:0.85;
        }

        .btn{
            display:block;
            padding:16px;
            margin:20px 0;
            border-radius:12px;
            text-decoration:none;
            font-size:18px;
            font-weight:600;
            transition:0.3s;
        }

        .admin-btn{
            background:#ff4b5c;
            color:white;
        }

        .admin-btn:hover{
            background:#e84118;
            transform:translateY(-4px);
            box-shadow:0 15px 25px rgba(0,0,0,0.4);
        }

        .user-btn{
            background:#00c9a7;
            color:white;
        }

        .user-btn:hover{
            background:#00a887;
            transform:translateY(-4px);
            box-shadow:0 15px 25px rgba(0,0,0,0.4);
        }

        .footer{
            margin-top:30px;
            font-size:12px;
            opacity:0.7;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Food Order System</h1>
    <p>Please select your access panel</p>

    <!-- Admin Login -->
    <a href="<?php echo SITEURL; ?>admin/login.php" class="btn admin-btn">
        🔐 Admin Login
    </a>

    <!-- User Login -->
    <a href="<?php echo SITEURL; ?>login.php" class="btn user-btn">
        👤 User Login
    </a>

    <div class="footer">
        © <?php echo date("Y"); ?> Food Order Management
    </div>
</div>

</body>
</html>
