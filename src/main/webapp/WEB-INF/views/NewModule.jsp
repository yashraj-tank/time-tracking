<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">

<title>Add New Module</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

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
						<h3 class="font-weight-bold">New Module</h3>
					</div>
				</div>

				<!-- Form Section -->
				<div class="row">
					<div class="col-md-6 grid-margin stretch-card">
						<div class="card">
							<div class="card-body">

								<div class="d-flex justify-content-between">
									<p class="card-title">Add Module</p>
									<a href="listModule" class="text-info">View All</a>
								</div>

								<form action="saveModule" method="post">

									<!-- Project Dropdown (Foreign Key Direct) -->
									<div class="form-group">
										<label>Select Project</label>
										<select class="form-control"
											name="projectId" required>

											<option value="">-- Select Project --</option>

											<c:forEach var="p" items="${allProject}">
												<option value="${p.projectId}">
													${p.projectName}
												</option>
											</c:forEach>

										</select>
									</div>

									<!-- Module Name -->
									<div class="form-group">
										<label>Module Name</label>
										<input type="text"
											class="form-control"
											name="moduleName"
											required />
									</div>

									<!-- Module Detail -->
									<div class="form-group">
										<label>Module Detail</label>
										<textarea class="form-control"
											name="moduleDetail"
											rows="3"
											required></textarea>
									</div>

									<!-- Dates -->
									<div class="row">
										<div class="col-md-6 form-group">
											<label>Start Date</label>
											<input type="date"
												class="form-control"
												name="moduleStart"
												required />
										</div>

										<div class="col-md-6 form-group">
											<label>End Date</label>
											<input type="date"
												class="form-control"
												name="moduleEnd"
												required />
										</div>
									</div>

									<!-- Status -->
									<div class="form-group">
										<label>Status</label>
										<select class="form-control"
											name="moduleStatus"
											required>
											<option value="true">IN_PROGRESS</option>
											<option value="false">DONE</option>
										</select>
									</div>

									<!-- Submit Button -->
									<div style="text-align:center; margin-top:20px;">
										<button type="submit"
											class="btn btn-primary">
											Save Module
										</button>
									</div>

								</form>

							</div>
						</div>
					</div>
				</div>

			</div>

			<!-- Footer -->
			<jsp:include page="AdminFooter.jsp"></jsp:include>

		</div>
	</div>
</div>

</body>
</html>
