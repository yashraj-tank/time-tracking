<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Projects</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

</head>
<body>

	<!-- Header -->
	<jsp:include page="AdminHeader.jsp"></jsp:include>

	<!-- Sidebar -->
	<jsp:include page="AdminSidebar.jsp"></jsp:include>

	<!-- Main Panel -->
	<div class="main-panel">

		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3>Project List</h3>
			<a href="newProject" class="btn btn-primary">
				Add Project
			</a>
		</div>

		<div class="card shadow-sm">
			<div class="card-body">

				<div class="table-responsive">
					<table class="table table-bordered table-striped">
						<thead class="table-dark">
							<tr>
								<th>#</th>
								<th>Project Name</th>
								<th>Detail</th>
								<th>Created By</th>
								<th>Start Date</th>
								<th>End Date</th>
								<th>Status</th>
								<th>Created At</th>
								<th>Action</th>
							</tr>
						</thead>

						<tbody>

							<!-- If Empty -->
							<c:if test="${empty projectList}">
								<tr>
									<td colspan="9" class="text-center text-muted">
										No Projects Found
									</td>
								</tr>
							</c:if>

							<!-- Loop -->
							<c:forEach var="project"
								items="${projectList}"
								varStatus="i">

								<tr>
									<td>${i.index + 1}</td>

									<td>${project.projectName}</td>
									<td>${project.projectDetail}</td>
									<td>${project.createdBy}</td>
									<td>${project.startDate}</td>
									<td>${project.endDate}</td>
									<td>
										<c:choose>
											<c:when test="${project.status}">
												<span class="badge bg-success">
													ACTIVE
												</span>
											</c:when>
											<c:otherwise>
												<span class="badge bg-secondary">
													COMPLETED
												</span>
											</c:otherwise>
										</c:choose>
									</td>
									<td>${project.projectCreatedAt}</td>

									<td>
										<a href="editProject?id=${project.projectId}"
											class="btn btn-sm btn-warning">
											Edit
										</a>

										<a href="deleteProject?id=${project.projectId}"
											class="btn btn-sm btn-danger"
											onclick="return confirm('Are you sure you want to delete this project?')">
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

		<jsp:include page="AdminFooter.jsp"></jsp:include>

	</div>

</body>
</html>
