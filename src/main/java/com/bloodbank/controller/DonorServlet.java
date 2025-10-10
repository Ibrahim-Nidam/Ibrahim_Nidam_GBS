package com.bloodbank.controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import com.bloodbank.model.Donor;
import com.bloodbank.model.enums.*;
import com.bloodbank.repository.DonorRepository;
import com.bloodbank.service.DonorService;

import jakarta.persistence.RollbackException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DonorServlet extends HttpServlet {
    private final DonorService donorService = new DonorService();
    private final DonorRepository donorRepository = new DonorRepository();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {
        
        String path = req.getServletPath();
        
        try {
            switch (path) {
                case "/donor":
                case "/donor/add":
                    showAddForm(req, res);
                    break;
                case "/donor/list":
                    listDonors(req, res);
                    break;
                case "/donor/edit":
                    showEditForm(req, res);
                    break;
                case "/donor/delete":
                    deleteDonor(req, res);
                    break;
                default:
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Page not found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error: " + e.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
        throws ServletException, IOException {
        
        String path = req.getServletPath();
        
        try {
            if ("/donor/add".equals(path)) {
                addDonor(req, res);
            } else if ("/donor/edit".equals(path)) {
                updateDonor(req, res);
            } else {
                res.sendError(HttpServletResponse.SC_NOT_FOUND, "Page not found");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("errorMessage", e.getMessage());
            if ("/donor/add".equals(path)) {
                showAddForm(req, res);
            } else {
                showEditForm(req, res);
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error: " + e.getMessage());
        }
    }

    private void showAddForm(HttpServletRequest req, HttpServletResponse res)
        throws ServletException, IOException {
        req.setAttribute("bloodGroups", BloodGroup.values());
        req.setAttribute("rhesusOptions", Rhesus.values());
        req.setAttribute("sexOptions", Sex.values());
        req.setAttribute("medicalConditions", MedicalCondition.values());
        req.getRequestDispatcher("/WEB-INF/views/donor/form.jsp").forward(req, res);
    }

    private void listDonors(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String statusParam = req.getParameter("status");
        DonorStatus status = null;
        if (statusParam != null && !statusParam.isEmpty()) {
            try {
                status = DonorStatus.valueOf(statusParam.toUpperCase());
            } catch (IllegalArgumentException e) {
                req.setAttribute("errorMessage", "Invalid status filter: " + statusParam);
            }
        }
        List<Donor> donors = donorService.getDonorsByStatus(status);
        req.setAttribute("donors", donors);
        req.setAttribute("statusOptions", DonorStatus.values());
        req.getRequestDispatcher("/WEB-INF/views/donor/list.jsp").forward(req, res);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id != null && !id.isEmpty()) {
            try {
                Donor donor = donorRepository.findById(UUID.fromString(id));
                if (donor != null) {
                    req.setAttribute("donor", donor);
                    req.setAttribute("bloodGroups", BloodGroup.values());
                    req.setAttribute("rhesusOptions", Rhesus.values());
                    req.setAttribute("sexOptions", Sex.values());
                    req.setAttribute("medicalConditions", MedicalCondition.values());
                    req.getRequestDispatcher("/WEB-INF/views/donor/form.jsp").forward(req, res);
                } else {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Donor not found");
                }
            } catch (IllegalArgumentException e) {
                res.sendRedirect(req.getContextPath() + "/donor/list");
            }
        } else {
            res.sendRedirect(req.getContextPath() + "/donor/list");
        }
    }
    
    private void addDonor(HttpServletRequest req, HttpServletResponse res) 
        throws IOException, ServletException {
        try {
            Donor donor = extractDonorFromRequest(req);
            donorService.addDonor(donor);
            res.sendRedirect(req.getContextPath() + "/donor/list");
        } catch (IllegalArgumentException e) {
            req.setAttribute("errorMessage", e.getMessage());
            showAddForm(req, res);
        } catch (RollbackException e) {
            if (e.getCause() instanceof org.hibernate.exception.ConstraintViolationException) {
                req.setAttribute("errorMessage", "Erreur : Le CIN saisi existe déjà. Veuillez utiliser un CIN unique.");
                showAddForm(req, res);
            } else {
                throw e;
            }
        }
    }

    private void updateDonor(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {
        try {
            String id = req.getParameter("id");
            if (id == null || id.isEmpty()) {
                throw new IllegalArgumentException("Donor ID is required");
            }
            Donor donor = donorRepository.findById(UUID.fromString(id));
            if (donor != null) {
                updateDonorFromRequest(donor, req);
                donorService.updateDonor(donor);
                //req.getSession().setAttribute("successMessage", "Donor modified successfully.");
                res.sendRedirect(req.getContextPath() + "/donor/list");
            } else {
                res.sendError(HttpServletResponse.SC_NOT_FOUND, "Donor not found");
            }
        } catch (IllegalArgumentException e) {
            req.setAttribute("errorMessage", e.getMessage());
            showEditForm(req, res);
        } catch (RollbackException e) {
            if (e.getCause() instanceof org.hibernate.exception.ConstraintViolationException) {
                req.setAttribute("errorMessage", "Erreur : CIN already exists.");
                showEditForm(req, res);
            } else {
                throw e;
            }
        }
    }
    
    private void deleteDonor(HttpServletRequest req, HttpServletResponse res) 
        throws IOException {
        String id = req.getParameter("id");
        if (id != null && !id.isEmpty()) {
            try {
                Donor donor = donorRepository.findById(UUID.fromString(id));
                if (donor != null) {
                    donorRepository.delete(donor);
                }
            } catch (IllegalArgumentException e) {
                e.printStackTrace();
            }
        }
        res.sendRedirect(req.getContextPath() + "/donor/list");
    }
    
    private Donor extractDonorFromRequest(HttpServletRequest req) {
        Donor donor = new Donor();
        updateDonorFromRequest(donor, req);
        return donor;
    }

    private void updateDonorFromRequest(Donor donor, HttpServletRequest req) {
        Map<String, String> params = extractAndValidateParams(req);
        applyParamsToDonor(donor, params, req.getParameterValues("medicalConditions"));
    }

    private Map<String, String> extractAndValidateParams(HttpServletRequest req) {
        Map<String, String> params = new HashMap<>();
        params.put("firstName", req.getParameter("firstName"));
        params.put("lastName", req.getParameter("lastName"));
        params.put("cin", req.getParameter("cin"));
        params.put("phone", req.getParameter("phone")); // Add this line
        params.put("sex", req.getParameter("sex"));
        params.put("dayOfBirth", req.getParameter("dayOfBirth"));
        params.put("bloodGroup", req.getParameter("bloodGroup"));
        params.put("rhesus", req.getParameter("rhesus"));
        params.put("weight", req.getParameter("weight"));

        // Validate required fields
        for (Map.Entry<String, String> entry : params.entrySet()) {
            if (entry.getValue() == null || entry.getValue().trim().isEmpty()) {
                throw new IllegalArgumentException("Champ requis manquant : " + entry.getKey());
            }
        }

        return params;
    }

    private void applyParamsToDonor(Donor donor, Map<String, String> params, String[] conditions) {
        try {
            donor.setFirstName(params.get("firstName").trim());
            donor.setLastName(params.get("lastName").trim());
            donor.setCin(params.get("cin").trim());
            donor.setPhoneNumber(params.get("phone").trim()); // Add this line (note the typo in your User class)
            donor.setSex(Sex.valueOf(params.get("sex")));
            donor.setDayOfBirth(LocalDate.parse(params.get("dayOfBirth")));
            donor.setBloodGroup(BloodGroup.valueOf(params.get("bloodGroup")));
            donor.setRhesus(Rhesus.valueOf(params.get("rhesus")));
            donor.setWeight(Double.parseDouble(params.get("weight")));

            if (conditions != null) {
                List<MedicalCondition> list = Arrays.stream(conditions)
                        .map(MedicalCondition::valueOf)
                        .toList();
                donor.setMedicalConditions(list);
            } else {
                donor.setMedicalConditions(List.of());
            }
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("Format de données invalide : " + e.getMessage());
        }
    }

}