<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

</head>
<body>

	<!-- Header -->
	<jsp:include page="AdminHeader.jsp"></jsp:include>

	<!-- Sidebar -->
	<jsp:include page="AdminSidebar.jsp"></jsp:include>

	<!-- Main Panel -->
	<div class="main-panel">

		<h3>Dashboard</h3>
		<p class="text-muted">Welcome to the admin dashboard.</p>

		<div class="row">

			<div class="col-md-3">
				<div class="card shadow-sm">
					<div class="card-body">
						<h6>Total Developers</h6>
						<h4>120</h4>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow-sm">
					<div class="card-body">
						<h6>Total Projects</h6>
						<h4>12</h4>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow-sm">
					<div class="card-body">
						<h6>Total Modules</h6>
						<h4>340</h4>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow-sm">
					<div class="card-body">
						<h6>Tasks</h6>
						<h4>1,200</h4>
					</div>
				</div>
			</div>

		</div>

		<!-- Footer -->
		<jsp:include page="AdminFooter.jsp"></jsp:include>

	</div>

</body>
</html>
