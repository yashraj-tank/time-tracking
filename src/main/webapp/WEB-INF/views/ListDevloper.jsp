<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>List Developer</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

<style>
.btn-edit {
	background: #ffc107;
	color: black;
}

.btn-delete {
	background: #dc3545;
}
</style>

</head>
<body>
	<div class="container-scroller">

		<!-- Header -->
		<jsp:include page="AdminHeader.jsp"></jsp:include>

		<div class="container-fluid page-body-wrapper">

			<!-- Sidebar -->
			<jsp:include page="AdminSidebar.jsp"></jsp:include>

			<div class="main-panel">
				<div class="content-wrapper">

					<!-- Page Title -->
					<div class="row">
						<div class="col-md-12 grid-margin">
							<h3 class="font-weight-bold">List Developer</h3>
						</div>
					</div>

					<!-- Table Card -->
					<div class="row">
						<div class="col-md-12">
							<div class="card">
								<div class="card-body">

									<div class="d-flex justify-content-between">
										<p class="card-title">All Developers</p>
										<a href="newDeveloper" class="text-info">New</a>
									</div>

									<div class="table-responsive">
										<table class="table table-bordered table-striped">
											<thead class="table-dark">
												<tr>
													<th>#</th>
													<th>Name</th>
													<th>Email</th>
													<th>Role</th>
													<th>Gender</th>
													<th>Contact</th>
													<th>Action</th>
												</tr>
											</thead>
											<tbody>

												<!-- If Empty -->
												<c:if test="${empty devloperList}">
													<tr>
														<td colspan="7"
															class="text-center text-muted">
															No Developers Found
														</td>
													</tr>
												</c:if>

												<!-- Loop -->
												<c:forEach var="dev"
													items="${devloperList}"
													varStatus="i">

													<tr>
														<td>${i.index + 1}</td>

														<td>
															${dev.firstName} ${dev.lastName}
														</td>

														<td>${dev.email}</td>
														<td>${dev.role}</td>
														<td>${dev.gender}</td>
														<td>${dev.contactNum}</td>

														<td>
															<a href="editDeveloper?id=${dev.devloperId}"
																class="btn btn-sm btn-warning">
																Edit
															</a>

															<a href="deleteDeveloper?id=${dev.devloperId}"
																class="btn btn-sm btn-danger"
																onclick="return confirm('Are you sure you want to delete this developer?')">
																Delete
															</a>
														</td>

													</tr>

												</c:forEach>

											</tbody>
										</table>
									</div>

								</div>
							</div>
						</div>
					</div>

				</div>

				<jsp:include page="AdminFooter.jsp"></jsp:include>

			</div>
		</div>
	</div>

</body>
</html>
