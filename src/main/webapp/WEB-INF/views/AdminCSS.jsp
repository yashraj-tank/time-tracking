<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	background-color: #f4f6f9;
	margin: 0;
	padding: 0;
}

/* ================= Sidebar ================= */
.sidebar {
	height: 100vh;
	background-color: #212529;
	color: #fff;
	position: fixed;
	top: 0;
	left: 0;
	width: 240px;
	padding-top: 20px;
}

.sidebar a {
	color: #adb5bd;
	text-decoration: none;
	padding: 12px 20px;
	display: block;
	transition: 0.3s;
}

.sidebar a:hover {
	background-color: #343a40;
	color: #fff;
}

.sidebar .active {
	background-color: #0d6efd;
	color: #fff;
}

/* ================= Main Panel ================= */
.main-panel {
	margin-left: 240px;   /* SAME AS SIDEBAR WIDTH */
	padding: 20px;
	min-height: 100vh;
}

/* ================= Footer ================= */
footer {
	background-color: #fff;
	border-top: 1px solid #dee2e6;
	padding: 10px;
	text-align: center;
	margin-top: 20px;
}

/* ================= Responsive ================= */
@media (max-width: 768px) {

	.sidebar {
		width: 200px;
	}

	.main-panel {
		margin-left: 200px;
	}

}
</style>
