package controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CommentServlet", urlPatterns = {"/CommentServlet"})
public class CommentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("guestbook.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String comment = request.getParameter("comment");

        if (name == null || name.trim().isEmpty() || comment == null || comment.trim().isEmpty()) {
            response.sendRedirect("guestbook.jsp?error=1");
            return;
        }

        String date = new SimpleDateFormat("d MMM yyyy, h:mm a").format(new Date());

        ServletContext application = getServletContext();
        ArrayList<String[]> comments = (ArrayList<String[]>) application.getAttribute("comments");
        if (comments == null) {
            comments = new ArrayList<String[]>();
            application.setAttribute("comments", comments);
        }

        String[] newComment = {name.trim(), comment.trim(), date};
        comments.add(0, newComment);

        response.sendRedirect("guestbook.jsp");
    }
}
