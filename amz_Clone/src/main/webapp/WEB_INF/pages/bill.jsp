<%@ page contentType="text/html; charset=UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

		<!DOCTYPE html>
		<html>

		<head>
			<title>AMZ | Bill</title>
			<link rel="stylesheet" href="/css/style.css">
		</head>

		<body>

			<%@ include file="header.jsp" %>
				<h3 class="message">${msg}</h3>
				<div style="width: 85%; margin:auto;text-align: center;">
					<div class="bill-container">

						<h2>Your Bill</h2>

						<table border="1" width="80%" align="center">

							<tr>
								<th>Product Image</th>
								<th>Name</th>
								<th>Category</th>
								<th>Price</th>
							</tr>

							<c:forEach var="p" items="${cartProducts}">

								<tr>

									<td>
										<img src="${pageContext.request.contextPath}${p.imagepath}" width="80">
									</td>

									<td>${p.name}</td>

									<td>${p.category}</td>

									<td>₹ ${p.price}</td>

								</tr>

							</c:forEach>

						</table>

						<h3 style="text-align:center;margin-top:20px;">
							Total Bill : ₹ ${totalBill}
						</h3>

					</div>

					
					<!-- Payment Options -->
					<!-- Payment Options -->
					<!-- Payment Options -->
					<div class="payment-container">
					    <h3>Select Payment Method</h3>

					    <form action="placeOrder" method="post" id="paymentForm">

					        <!-- COD -->
					        <label class="payment-option">
					            <input type="radio" name="paymentMethod" value="COD" required onclick="toggleFields()">
					            <span>Cash on Delivery (COD)</span>
					        </label>

					        <!-- UPI -->
					        <label class="payment-option">
					            <input type="radio" name="paymentMethod" value="UPI" onclick="toggleFields()">
					            <span>UPI Payment</span>
					        </label>

					        <!-- CARD -->
					        <label class="payment-option">
					            <input type="radio" name="paymentMethod" value="CARD" onclick="toggleFields()">
					            <span>Credit / Debit Card</span>
					        </label>

					        <!-- NETBANKING -->
					        <label class="payment-option">
					            <input type="radio" name="paymentMethod" value="NETBANKING" onclick="toggleFields()">
					            <span>Net Banking</span>
					        </label>

					        <!-- UPI Field -->
					        <div id="upiDiv" class="payment-field">
					            <label>Enter UPI ID</label>
					            <input type="text" name="upiId" placeholder="example@upi">
					        </div>

					        <!-- Card Field -->
					        <div id="cardDiv" class="payment-field">
					            <label>Card Number</label>
					            <input type="text" name="cardNumber" placeholder="XXXX-XXXX-XXXX-XXXX">
					        </div>

					        <button type="submit" class="btn-place-order">Place Order</button>
					    </form>
					</div>

					<script>
					function toggleFields() {
					    const method = document.querySelector('input[name="paymentMethod"]:checked').value;
					    document.getElementById('upiDiv').style.display = (method === 'UPI') ? 'block' : 'none';
					    document.getElementById('cardDiv').style.display = (method === 'CARD') ? 'block' : 'none';
					}
					</script>
				</div>

				<%@ include file="footer.jsp" %>

		</body>

		</html>