<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Project</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

</head>
<body>

	<!-- Header -->
	<jsp:include page="AdminHeader.jsp"></jsp:include>

	<!-- Sidebar -->
	<jsp:include page="AdminSidebar.jsp"></jsp:include>

<div class="content">
	<div class="container mt-3">
		<div class="row justify-content-center">
			<div class="col-lg-8 col-md-10 col-sm-12">

				<div class="card shadow-sm">
					<div class="card-header bg-primary text-white text-center py-2">
						<h5 class="mb-0">Add New Project</h5>
					</div>

					<div class="card-body py-3">
						<form action="saveProject" method="post">

							<div class="row">

								<!-- Project Name -->
								<div class="col-md-6 mb-3">
									<label class="form-label">Project Name</label>
									<input type="text" name="projectName"
										class="form-control form-control-sm" required>
								</div>

								<!-- Created By -->
								<div class="col-md-6 mb-3">
									<label class="form-label">Created By</label>
									<input type="text" name="createdBy"
										class="form-control form-control-sm" required>
								</div>

								<!-- Start Date -->
								<div class="col-md-6 mb-3">
									<label class="form-label">Start Date</label>
									<input type="date" name="startDate"
										class="form-control form-control-sm" required>
								</div>

								<!-- End Date -->
								<div class="col-md-6 mb-3">
									<label class="form-label">End Date</label>
									<input type="date" name="endDate"
										class="form-control form-control-sm" required>
								</div>

								<!-- Status -->
								<div class="col-md-6 mb-3">
									<label class="form-label">Project Status</label>
									<select name="status"
										class="form-control form-control-sm" required>
										<option value="true">ACTIVE</option>
										<option value="false">COMPLETED</option>
									</select>
								</div>

								<!-- Project Detail -->
								<div class="col-md-6 mb-3">
									<label class="form-label">Project Detail</label>
									<textarea name="projectDetail"
										class="form-control form-control-sm"
										rows="2" required></textarea>
								</div>

							</div>

							<!-- Submit Button -->
							<div class="text-center mt-2">
								<button type="submit"
									class="btn btn-success btn-sm px-4">
									Save Project
								</button>
							</div>

						</form>
					</div>
				</div>

			</div>
		</div>
	</div>
</div>


	<!-- Footer -->
	<jsp:include page="AdminFooter.jsp"></jsp:include>

</body>
</html>
