<!--<div Class="header">
	<h1>AMZ</h1>
	<div Class="nav">
		<a href="/">Home</a>
		<a href="/login">Login</a>
		<a href="#">Profile</a>
		<a href="/products">Products</a>
		<a href="/shop">Shopping</a>
		<a href="/cart">cart</a>
		<a href="#">Logout</a>-->


<link rel="stylesheet" href="<%=request.getContextPath()%>/css/navbar.css">

<div class="navbar">

	<a href="/index" class="logo">Amazon</a>

	<div class="menu">

		<!-- Customer Dropdown -->
		<!--<div class="dropdown">
			<button class="dropbtn">Customer</button>
			<div class="dropdown-content">-->
				
			<!--	<a href="<%=request.getContextPath()%>/index">Home</a>-->

				<a href="<%=request.getContextPath()%>/login">login</a>
				<a href="<%=request.getContextPath()%>/profile">Profile</a>
				<a href="<%=request.getContextPath()%>/products">Products</a>
				<a href="<%=request.getContextPath()%>/shop"> Shopping</a>
				<a href="<%=request.getContextPath()%>/cart">cart</a>
				<a href="<%=request.getContextPath()%>/logout">Logout</a>
			</div>
		</div>

		<!-- Products Dropdown -->
		<!--<div class="dropdown">
			<button class="dropbtn">Products</button>
			<div class="dropdown-content">
				<a href="/product">Add Product</a>
				<a href="/list">View Products</a>
			</div>
		</div>-->

		<!-- Shopping Dropdown (NEW) -->
		<!--<div class="dropdown">
			<a href="/shop"> <button class="dropbtn">Shopping</button></a>

		</div>

		<!-- Cart 
		<a href="/cart">Cart</a>-->

	</div>

	<!-- Logout -->
	<!--<a href="/" class="logout">Logout</a>-->

</div>


<!--</div>
</div>-->