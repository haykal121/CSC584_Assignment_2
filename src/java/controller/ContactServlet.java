package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProfileBean;

@WebServlet(name = "ContactServlet", urlPatterns = {"/ContactServlet"})
public class ContactServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String intro = request.getParameter("intro");
        String[] hobbies = request.getParameterValues("hobby");

        String error = null;
        if (name == null || name.trim().isEmpty()
                || studentId == null || studentId.trim().isEmpty()
                || program == null || program.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || intro == null || intro.trim().isEmpty()) {
            error = "Please fill in all the fields.";
        } else if (studentId.trim().length() != 10) {
            error = "Student ID must be 10 digits.";
        } else if (!email.contains("@")) {
            error = "Please enter a valid email address.";
        }

        if (error != null) {
            request.setAttribute("error", error);
            request.getRequestDispatcher("profile.jsp").forward(request, response);
            return;
        }

        String[] myHobbies = {"Coding", "Drawing", "Gaming", "Music"};
        String hobbyText = "";
        String sameHobbies = "";

        if (hobbies != null) {
            for (int i = 0; i < hobbies.length; i++) {
                if (i > 0) {
                    hobbyText += ", ";
                }
                hobbyText += hobbies[i];

                for (int j = 0; j < myHobbies.length; j++) {
                    if (hobbies[i].equals(myHobbies[j])) {
                        if (!sameHobbies.isEmpty()) {
                            sameHobbies += ", ";
                        }
                        sameHobbies += hobbies[i];
                    }
                }
            }
        } else {
            hobbyText = "-";
        }

        ProfileBean profile = new ProfileBean();
        profile.setName(name.trim());
        profile.setStudentId(studentId.trim());
        profile.setProgram(program.trim().toUpperCase());
        profile.setEmail(email.trim());
        profile.setHobbies(hobbyText);
        profile.setIntro(intro.trim());

        try {
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
            String query = "INSERT INTO profiles (name, student_id, program, email, hobbies, intro) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, profile.getName());
            stmt.setString(2, profile.getStudentId());
            stmt.setString(3, profile.getProgram());
            stmt.setString(4, profile.getEmail());
            stmt.setString(5, profile.getHobbies());
            stmt.setString(6, profile.getIntro());
            stmt.executeUpdate();
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Sorry, your profile could not be saved. Please try again later.");
            request.getRequestDispatcher("profile.jsp").forward(request, response);
            return;
        }

        request.setAttribute("profile", profile);
        request.setAttribute("sameHobbies", sameHobbies);

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
