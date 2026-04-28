package org.example.controller;

import org.example.dao.GenericDao;
import org.example.models.Patient;
import org.example.models.RendezVous;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/appointments")
public class AppointmentServlet extends HttpServlet {
    private GenericDao<RendezVous> rvDao = new GenericDao<>(RendezVous.class);
    private GenericDao<Patient> patientDao = new GenericDao<>(Patient.class);

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            rvDao.delete(id);
            resp.sendRedirect("appointments");
        } else {
            List<RendezVous> appointments = rvDao.findAll();
            List<Patient> patients = patientDao.findAll();
            req.setAttribute("appointments", appointments);
            req.setAttribute("patients", patients);
            req.getRequestDispatcher("/views/appointments.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            RendezVous rv = new RendezVous();
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                rv.setId(Long.parseLong(idStr));
            }
            
            String dateStr = req.getParameter("dateHeure");
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date date = sdf.parse(dateStr);
            rv.setDateHeure(date);
            
            rv.setDescription(req.getParameter("description"));
            
            Long patientId = Long.parseLong(req.getParameter("patientId"));
            Patient p = patientDao.find(patientId);
            rv.setPatient(p);

            if (rv.getId() != null) {
                rvDao.update(rv);
            } else {
                rvDao.create(rv);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect("appointments");
    }
}
