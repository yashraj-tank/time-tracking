<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <title>Login</title>

    <style>
        body {
            background: #f5f6fa;
        }

        .login-wrapper {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 15px;  /* ✅ prevents bottom overlap */
        }

        .login-card {
            width: 100%;
            max-width: 320px;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.08);
            background: #fff;
        }
    </style>
</head>

<body>

    <div class="login-wrapper">

        <div class="login-card">

            <h4 class="text-center mb-4">Login</h4>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <form action="loginUser" method="post">

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email"
                           class="form-control form-control-sm"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password"
                           class="form-control form-control-sm"
                           required>
                </div>

                <button type="submit" class="btn btn-primary btn-sm w-100">
                    Login
                </button>

                <p class="text-center mt-3 mb-1 small">
                    Don't have an account?
                    <a href="devloper">Sign up</a>
                </p>

                <p class="text-center small">
                    Forget Password?
                    <a href="forgetpassword">Click Here</a>
                </p>

            </form>

        </div>

    </div>

</body>
</html>
