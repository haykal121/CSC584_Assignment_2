<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Your Profile - Haykal</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@400;500;700&family=Instrument+Serif:ital@0;1&display=swap">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <header class="nav">
            <a class="logo" href="index.html">haykal<span>.</span></a>
            <nav>
                <a href="index.html">About</a>
                <a class="on" href="index.html#contact">Say hello</a>
                <a href="ViewProfilesServlet">Profiles</a>
                <a href="guestbook.jsp">Guestbook</a>
            </nav>
        </header>

        <main class="wrap narrow">
            <c:if test="${not empty error}">
                <h1 class="title">Oops.</h1>
                <p class="error"><i class="bi bi-exclamation-circle"></i> <c:out value="${error}"/></p>
                <a class="btn" href="javascript:history.back()"><i class="bi bi-arrow-left"></i> Go back and fix it</a>
            </c:if>

            <c:if test="${empty error}">
                <h1 class="title">Thanks, <mark><c:out value="${profile.name}"/></mark>!</h1>
                <p class="lead">Nice to meet you. Your profile has been saved.</p>

                <c:if test="${not empty sameHobbies}">
                    <p class="match"><i class="bi bi-stars"></i> We both like <b><c:out value="${sameHobbies}"/></b>!</p>
                </c:if>

                <section class="card index-card">
                    <h2>Your profile</h2>
                    <table class="facts">
                        <tr><td><i class="bi bi-person"></i> Name</td><td><c:out value="${profile.name}"/></td></tr>
                        <tr><td><i class="bi bi-credit-card-2-front"></i> Student ID</td><td><c:out value="${profile.studentId}"/></td></tr>
                        <tr><td><i class="bi bi-mortarboard"></i> Program</td><td><c:out value="${profile.program}"/></td></tr>
                        <tr><td><i class="bi bi-envelope"></i> Email</td><td><c:out value="${profile.email}"/></td></tr>
                        <tr><td><i class="bi bi-heart"></i> Hobbies</td><td><c:out value="${profile.hobbies}"/></td></tr>
                    </table>
                    <blockquote><c:out value="${profile.intro}"/></blockquote>
                </section>

                <p class="links">
                    <a class="btn" href="ViewProfilesServlet"><i class="bi bi-people"></i> View all profiles</a>
                    <a href="guestbook.jsp">Sign my guestbook</a>
                </p>
            </c:if>
        </main>

        <footer class="foot">CSC584 Individual Assignment 2 &middot; 2026906537</footer>
    </body>
</html>
