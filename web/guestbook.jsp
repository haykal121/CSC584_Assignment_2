<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Guestbook - Haykal</title>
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
                <a href="ViewProfilesServlet">Profiles</a>
                <a class="on" href="guestbook.jsp">Guestbook</a>
            </nav>
        </header>

        <main class="wrap">
            <h1 class="title">Guestbook</h1>
            <p class="lead">Stick a note on my wall. Everyone who visits can read it.</p>

            <div class="split">
                <form class="card form" action="CommentServlet" method="post">
                    <c:if test="${not empty param.error}">
                        <p class="error"><i class="bi bi-exclamation-circle"></i> Please write your name and a comment.</p>
                    </c:if>

                    <label for="name">Name</label>
                    <input type="text" id="name" name="name" required>

                    <label for="comment">Comment</label>
                    <textarea id="comment" name="comment" rows="4" required></textarea>

                    <button class="btn" type="submit"><i class="bi bi-pin-angle"></i> Pin it</button>
                </form>

                <div class="notes">
                    <c:if test="${empty applicationScope.comments}">
                        <p class="muted">No notes yet. Be the first!</p>
                    </c:if>

                    <c:forEach var="cm" items="${applicationScope.comments}">
                        <div class="note">
                            <p><c:out value="${cm[1]}"/></p>
                            <span>&mdash; <c:out value="${cm[0]}"/>, <c:out value="${cm[2]}"/></span>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </main>

        <footer class="foot">CSC584 Individual Assignment 2 &middot; 2026906537</footer>
    </body>
</html>
