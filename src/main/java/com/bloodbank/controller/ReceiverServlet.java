package com.bloodbank.controller;

import com.bloodbank.model.Receiver;
import com.bloodbank.model.enums.BloodGroup;
import com.bloodbank.model.enums.ReceiverPriority;
import com.bloodbank.model.enums.Rhesus;
import com.bloodbank.model.enums.Sex;
import com.bloodbank.service.ReceiverService;
import com.bloodbank.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public class ReceiverServlet extends HttpServlet {
    private static final Logger logger = LoggerUtil.getLogger(ReceiverServlet.class);
    private final ReceiverService service = new ReceiverService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("Handling GET request for path: {}", request.getServletPath());
        String path = request.getServletPath();
        switch (path) {
            case "/receiver/add" -> showForm(request, response, null);
            case "/receiver/list" -> listReceivers(request, response);
            case "/receiver/edit" -> {
                UUID id = UUID.fromString(request.getParameter("id"));
                Receiver receiver = service.getReceiverById(id);
                showForm(request, response, receiver);
            }
            case "/receiver/delete" -> {
                UUID id = UUID.fromString(request.getParameter("id"));
                service.deleteReceiver(id);
                response.sendRedirect(request.getContextPath() + "/receiver/list");
            }
            default -> response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("Handling POST request for path: {}", request.getServletPath());
        String idParam = request.getParameter("id");
        Receiver receiver = idParam == null || idParam.isEmpty() ? new Receiver() : service.getReceiverById(UUID.fromString(idParam));

        try {
            receiver.setFirstName(request.getParameter("firstName"));
            receiver.setLastName(request.getParameter("lastName"));
            receiver.setCin(request.getParameter("cin"));
            receiver.setPhoneNumber(request.getParameter("phoneNumber"));
            receiver.setDayOfBirth(LocalDate.parse(request.getParameter("dayOfBirth")));
            receiver.setSex(Sex.valueOf(request.getParameter("sex")));
            receiver.setBloodGroup(BloodGroup.valueOf(request.getParameter("bloodGroup")));
            receiver.setRhesus(Rhesus.valueOf(request.getParameter("rhesus")));

            // Set blood group needed (same as blood group for now)
            receiver.setBloodGroupNeeded(BloodGroup.valueOf(request.getParameter("bloodGroup")));
            receiver.setRhesusNeeded(Rhesus.valueOf(request.getParameter("rhesus")));

            receiver.setPriority(ReceiverPriority.valueOf(request.getParameter("priority")));

            // Set registration date to today if creating new receiver
            if (idParam == null || idParam.isEmpty()) {
                receiver.setRegistrationDate(LocalDate.now());
                service.createReceiver(receiver);
            } else {
                service.updateReceiver(receiver);
            }
            response.sendRedirect(request.getContextPath() + "/receiver/list");
        } catch (IllegalArgumentException e) {
            logger.error("Invalid input data", e);
            request.setAttribute("error", "Données invalides : " + e.getMessage());
            showForm(request, response, receiver);
        }
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response, Receiver receiver) throws ServletException, IOException {
        request.setAttribute("receiver", receiver);
        request.getRequestDispatcher("/WEB-INF/views/receiver/form.jsp").forward(request, response);
    }

    private void listReceivers(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String priorityParam = request.getParameter("priority");
            ReceiverPriority priority = null;
            if (priorityParam != null && !priorityParam.isEmpty() && !priorityParam.equals("ALL")) {
                try {
                    priority = ReceiverPriority.valueOf(priorityParam);
                } catch (IllegalArgumentException e) {
                    logger.warn("Invalid priority parameter: {}", priorityParam);
                }
            }
            List<Receiver> receivers = service.getAllReceivers(priority);
            request.setAttribute("receivers", receivers);
            request.setAttribute("selectedPriority", priorityParam != null ? priorityParam : "ALL");
            request.getRequestDispatcher("/WEB-INF/views/receiver/list.jsp").forward(request, response);
        } catch (Exception e) {
            logger.error("Error fetching receivers", e);
            request.setAttribute("error", "Erreur lors de la récupération des receveurs");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}