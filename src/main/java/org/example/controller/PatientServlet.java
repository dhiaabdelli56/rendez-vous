package org.example.controller;

import org.example.dao.GenericDao;
import org.example.models.Patient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/patients")
public class PatientServlet extends HttpServlet {
    private GenericDao<Patient> patientDao = new GenericDao<>(Patient.class);

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            patientDao.delete(id);
            resp.sendRedirect("patients");
        } else {
            List<Patient> patients = patientDao.findAll();
            req.setAttribute("patients", patients);
            req.getRequestDispatcher("/views/patients.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        Patient patient = new Patient();
        if (idStr != null && !idStr.isEmpty()) {
            patient.setId(Long.parseLong(idStr));
        }
        patient.setNom(req.getParameter("nom"));
        patient.setPrenom(req.getParameter("prenom"));
        patient.setTelephone(req.getParameter("telephone"));
        patient.setEmail(req.getParameter("email"));

        if (patient.getId() != null) {
            patientDao.update(patient);
        } else {
            patientDao.create(patient);
        }
        resp.sendRedirect("patients");
    }
}
