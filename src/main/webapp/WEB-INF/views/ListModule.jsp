<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Module List</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

<style>
/* Keep content away from fixed sidebar */
.content {
    margin-left: 240px;   /* adjust if your sidebar width is different */
    padding: 20px;
}

/* Prevent table breaking layout */
.table-responsive {
    overflow-x: auto;
}

.custom-table {
    width: 100%;
    table-layout: fixed;
}

.custom-table th,
.custom-table td {
    word-wrap: break-word;
    white-space: normal;
}
</style>

</head>
<body>

<jsp:include page="AdminHeader.jsp"></jsp:include>
<jsp:include page="AdminSidebar.jsp"></jsp:include>

<div class="content">
    <div class="container-fluid">

        <div class="card shadow">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0">Module List</h5>
                <a href="newmodule" class="btn btn-light btn-sm">
                    Add Module
                </a>
            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table table-sm table-bordered table-hover text-center align-middle custom-table">

                        <thead class="table-dark">
                            <tr>
                                <th style="width:60px;">ID</th>
                                <th style="width:90px;">Project</th>
                                <th style="width:130px;">Module</th>
                                <th style="width:200px;">Detail</th>
                                <th style="width:110px;">Start</th>
                                <th style="width:110px;">End</th>
                                <th style="width:120px;">Status</th>
                                <th style="width:150px;">Action</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach items="${moduleList}" var="m">
                                <tr>
                                    <td>${m.moduleId}</td>
                                    <td>${m.projectId}</td>
                                    <td>${m.moduleName}</td>
                                    <td>${m.moduleDetail}</td>
                                    <td>${m.moduleStart}</td>
                                    <td>${m.moduleEnd}</td>

                                    <!-- Status Column -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${m.moduleStatus}">
                                                <span class="badge bg-success">
                                                    DONE
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark">
                                                    IN PROGRESS
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Action Column -->
                                    <td>
                                        <a href="editmodule?moduleId=${m.moduleId}"
                                           class="btn btn-sm btn-primary">
                                            Edit
                                        </a>

                                        <a href="deletemodule?moduleId=${m.moduleId}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Are you sure you want to delete this module?');">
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

<jsp:include page="AdminFooter.jsp"></jsp:include>

</body>
</html>
