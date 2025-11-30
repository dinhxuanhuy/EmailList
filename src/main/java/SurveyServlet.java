
import java.io.*;
import java.time.LocalDate;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.murach.survey.model.User;
import com.murach.survey.model.UserDB;
import utils.CookieUtil;

@WebServlet("/submit_info")
public class SurveyServlet extends HttpServlet  {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Set UTF-8 encoding for request and response to handle Vietnamese
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String url = "/Thanks.jsp";

        // Get parameters from the request
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String dateOfBirthStr = request.getParameter("dateOfBirth");
        String hearAboutUs = request.getParameter("hearAboutUs");
        String receiveAnnouncementsStr = request.getParameter("receiveAnnouncements");
        String communicationMethod = request.getParameter("communicationMethod");
        // try print those value
        System.out.println(firstName);
        System.out.println(lastName);

        // Convert date string to LocalDate
        LocalDate dateOfBirth = null;
        if (dateOfBirthStr != null && !dateOfBirthStr.isEmpty()) {
            dateOfBirth = LocalDate.parse(dateOfBirthStr);
        }

        // Convert checkbox value to boolean
        boolean receiveAnnouncements = "true".equals(receiveAnnouncementsStr);

        // Store data in User object
        User user = new User(firstName, lastName, email, dateOfBirth,
                           hearAboutUs, receiveAnnouncements, communicationMethod);
        System.out.println(user);
        request.setAttribute("user", user);
        UserDB.insert(user);
        CookieRes(request, response);
        // Set User object in request object and set URL

        url = "/Thanks.jsp";   // the "thanks" page

        // forward request and response objects to specified URL
        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        // Set UTF-8 encoding for GET requests as well
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        doPost(request, response);
    }
    protected void CookieRes(HttpServletRequest request,
                        HttpServletResponse response) {
        User user = (User) request.getAttribute("user");
        System.out.println(user);
        //save user attribute to cookies
        Cookie c1 = new Cookie("emailCookie", user.getEmail());
        c1.setMaxAge(60 * 60 * 24 * 365 * 2); // set age to 2 years
        c1.setPath("/");                      // allow entire app to access it
        response.addCookie(c1);
        Cookie c2 = new Cookie("firstNameCookie", user.getFirstName());
        c2.setMaxAge(60 * 60 * 24 * 365 * 2); // set age to 2 years
        c2.setPath("/");                      // allow entire app to access it
        response.addCookie(c2);
        Cookie c3 = new Cookie("lastNameCookie", user.getLastName());
        c3.setMaxAge(60 * 60 * 24 * 365 * 2); // set age to 2 years
        c3.setPath("/");                      // allow entire app to access it
        response.addCookie(c3);
    }
}
