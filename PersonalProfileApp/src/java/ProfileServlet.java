import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Base64;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/ProfileServlet")
@MultipartConfig(maxFileSize = 5242880) // 5MB max file size
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if ("update".equals(action)) {
            updateProfile(request, response);
        } else {
            createProfile(request, response);
        }
    }

    private void createProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        String photoData = null;
        Part photoPart = request.getPart("photo");

        if (photoPart != null && photoPart.getSize() > 0) {
            photoData = processPhoto(photoPart);
        }

        if (name == null || name.trim().isEmpty() ||
            studentId == null || studentId.trim().isEmpty() ||
            program == null || program.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {

            response.sendRedirect("index.html");
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("name", name);
        session.setAttribute("studentId", studentId);
        session.setAttribute("program", program);
        session.setAttribute("email", email);
        session.setAttribute("hobbies", hobbies != null ? hobbies : "Not specified");
        session.setAttribute("introduction", introduction != null ? introduction : "Not provided");
        session.setAttribute("photoData", photoData);

        request.setAttribute("name", name);
        request.setAttribute("studentId", studentId);
        request.setAttribute("program", program);
        request.setAttribute("email", email);
        request.setAttribute("hobbies", hobbies != null ? hobbies : "Not specified");
        request.setAttribute("introduction", introduction != null ? introduction : "Not provided");
        request.setAttribute("photoData", photoData);

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        String photoData = (String) session.getAttribute("photoData");
        Part photoPart = request.getPart("photo");

        if (photoPart != null && photoPart.getSize() > 0) {
            photoData = processPhoto(photoPart);
        }

        session.setAttribute("name", name);
        session.setAttribute("studentId", studentId);
        session.setAttribute("program", program);
        session.setAttribute("email", email);
        session.setAttribute("hobbies", hobbies != null ? hobbies : "Not specified");
        session.setAttribute("introduction", introduction != null ? introduction : "Not provided");
        session.setAttribute("photoData", photoData);

        request.setAttribute("name", name);
        request.setAttribute("studentId", studentId);
        request.setAttribute("program", program);
        request.setAttribute("email", email);
        request.setAttribute("hobbies", hobbies != null ? hobbies : "Not specified");
        request.setAttribute("introduction", introduction != null ? introduction : "Not provided");
        request.setAttribute("photoData", photoData);
        request.setAttribute("updated", true);

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    // ✅ Java 8 Compatible Method (replaces readAllBytes)
    private String processPhoto(Part photoPart) throws IOException {
        InputStream photoStream = photoPart.getInputStream();

        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int bytesRead;

        while ((bytesRead = photoStream.read(buffer)) != -1) {
            output.write(buffer, 0, bytesRead);
        }

        byte[] photoBytes = output.toByteArray();
        photoStream.close();

        String base64Photo = Base64.getEncoder().encodeToString(photoBytes);
        String contentType = photoPart.getContentType();

        return "data:" + contentType + ";base64," + base64Photo;
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}
