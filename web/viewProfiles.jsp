<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:if test="${profiles == null}">
    <c:redirect url="ViewProfilesServlet"/>
</c:if>
<!DOCTYPE html>
<html>
    <head>
        <title>Profiles - Haykal</title>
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
                <a href="index.html#contact">Say hello</a>
                <a class="on" href="ViewProfilesServlet">Profiles</a>
                <a href="guestbook.jsp">Guestbook</a>
            </nav>
        </header>

        <main class="wrap">
            <h1 class="title">Profiles</h1>
            <p class="lead">Everyone who has said hello to me.</p>

            <form class="form search" action="ViewProfilesServlet" method="get">
                <label for="search">Search by name or student ID</label>
                <div>
                    <input type="text" id="search" name="search" value="<c:out value='${search}'/>" placeholder="e.g. Ali or 2026">
                    <button class="btn" type="submit"><i class="bi bi-search"></i> Search</button>
                    <c:if test="${not empty search}">
                        <a href="ViewProfilesServlet">Clear</a>
                    </c:if>
                </div>
            </form>

            <c:if test="${not empty error}">
                <p class="error"><i class="bi bi-exclamation-circle"></i> <c:out value="${error}"/></p>
            </c:if>

            <c:if test="${empty error}">
                <p class="muted">
                    ${profiles.size()} profile(s)
                    <c:if test="${not empty search}">found for &ldquo;<c:out value="${search}"/>&rdquo;</c:if>
                </p>
            </c:if>

            <c:if test="${empty profiles and empty error}">
                <p class="muted">
                    <c:if test="${not empty search}">No profile matches your search.</c:if>
                    <c:if test="${empty search}">No profiles yet. <a href="index.html#contact">Be the first to say hello!</a></c:if>
                </p>
            </c:if>

            <div class="profiles">
                <c:forEach var="p" items="${profiles}">
                    <section class="card">
                        <h2><c:out value="${p.name}"/></h2>
                        <table class="facts">
                            <tr><td><i class="bi bi-credit-card-2-front"></i> Student ID</td><td><c:out value="${p.studentId}"/></td></tr>
                            <tr><td><i class="bi bi-mortarboard"></i> Program</td><td><c:out value="${p.program}"/></td></tr>
                            <tr><td><i class="bi bi-envelope"></i> Email</td><td><c:out value="${p.email}"/></td></tr>
                            <tr><td><i class="bi bi-heart"></i> Hobbies</td><td><c:out value="${p.hobbies}"/></td></tr>
                        </table>
                        <blockquote><c:out value="${p.intro}"/></blockquote>
                    </section>
                </c:forEach>
            </div>
        </main>

        <footer class="foot">CSC584 Individual Assignment 2 &middot; 2026906537</footer>
    </body>
</html>
