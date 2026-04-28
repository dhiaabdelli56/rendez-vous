package org.example.controller;

import org.example.dao.GenericDao;
import org.example.models.Doctor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import org.example.models.User;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/doctors")
public class DoctorServlet extends HttpServlet {
    private GenericDao<Doctor> doctorDao = new GenericDao<>(Doctor.class);

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        String action = req.getParameter("action");
        
        // Seul l'admin peut supprimer
        if ("delete".equals(action)) {
            if (user != null && "ADMIN".equals(user.getRole())) {
                Long id = Long.parseLong(req.getParameter("id"));
                doctorDao.delete(id);
            }
            resp.sendRedirect("doctors");
            return;
        }

        List<Doctor> doctors = doctorDao.findAll();
        req.setAttribute("doctors", doctors);
        req.getRequestDispatcher("/views/doctors.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        // Seul l'admin peut ajouter ou modifier
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("doctors?error=Unauthorized");
            return;
        }

        String idStr = req.getParameter("id");
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        String telephone = req.getParameter("telephone");
        String specialite = req.getParameter("specialite");
        String localTravail = req.getParameter("localTravail");
        String tempsOuverture = req.getParameter("tempsOuverture");

        Doctor doctor = new Doctor();
        if (idStr != null && !idStr.isEmpty()) {
            doctor.setId(Long.parseLong(idStr));
        }
        doctor.setNom(nom);
        doctor.setPrenom(prenom);
        doctor.setTelephone(telephone);
        doctor.setSpecialite(specialite);
        doctor.setLocalTravail(localTravail);
        doctor.setTempsOuverture(tempsOuverture);

        if (doctor.getId() != null) {
            doctorDao.update(doctor);
        } else {
            doctorDao.create(doctor);
        }

        resp.sendRedirect("doctors");
    }
}
