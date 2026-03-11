<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <style>
        /* Page background */
        body {
            font-family: Arial, sans-serif;
            background-color: #f3f3f3;
            margin: 0;
            padding: 0;
        }

        /* Centered container */
        .success-container {
            max-width: 600px;
            margin: 80px auto;
            background-color: #fff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        /* Success icon */
        .success-icon {
            font-size: 50px;
            color: #4CAF50;
            margin-bottom: 20px;
        }

        /* Success message */
        .success-message {
            font-size: 24px;
            font-weight: bold;
            color: #111;
            margin-bottom: 30px;
        }

        /* Continue Shopping button */
        .btn-continue {
            display: inline-block;
            text-decoration: none;
            background-color: #ffd814; /* Amazon yellow */
            color: #111;
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 4px;
            font-weight: bold;
            border: 1px solid #fcd200;
            transition: background 0.3s, box-shadow 0.3s;
        }

        .btn-continue:hover {
            background-color: #f7ca00;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        /* Optional small text */
        .info-text {
            margin-top: 15px;
            font-size: 14px;
            color: #555;
        }
    </style>
</head>
<body>

<div class="success-container">
    <div class="success-icon">&#10004;</div> <!-- checkmark icon -->
    <div class="success-message">${msg}</div>
    <a href="shop" class="btn-continue">Continue Shopping</a>
    <div class="info-text">
        Your order will be processed shortly. Thank you for shopping with us!
    </div>
</div>

</body>
</html>