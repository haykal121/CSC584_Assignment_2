package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProfileBean;

@WebServlet(name = "ViewProfilesServlet", urlPatterns = {"/ViewProfilesServlet"})
public class ViewProfilesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");
        if (search == null) {
            search = "";
        }
        search = search.trim();

        ArrayList<ProfileBean> profiles = new ArrayList<ProfileBean>();

        try {
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
            String query = "SELECT * FROM profiles WHERE LOWER(name) LIKE ? OR student_id LIKE ? ORDER BY id DESC";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, "%" + search.toLowerCase() + "%");
            stmt.setString(2, "%" + search + "%");
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                ProfileBean profile = new ProfileBean();
                profile.setId(rs.getInt("id"));
                profile.setName(rs.getString("name"));
                profile.setStudentId(rs.getString("student_id"));
                profile.setProgram(rs.getString("program"));
                profile.setEmail(rs.getString("email"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntro(rs.getString("intro"));
                profiles.add(profile);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Sorry, the profiles could not be loaded right now.");
        }

        request.setAttribute("profiles", profiles);
        request.setAttribute("search", search);
        request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
    }
}
