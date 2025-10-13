package com.bloodbank.controller;

import com.bloodbank.service.AssociationService;
import com.bloodbank.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;

import java.io.IOException;
import java.util.UUID;

public class AssociationServlet extends HttpServlet {
    private static final Logger logger = LoggerUtil.getLogger(AssociationServlet.class);
    private final AssociationService associationService = new AssociationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("Handling GET request for path: {}", request.getServletPath());
        String path = request.getServletPath();
        switch (path) {
            case "/association/match":
                showMatchForm(request, response);
                break;
            case "/association/list":
                showAssociationList(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("Handling POST request for path: {}", request.getServletPath());
        String path = request.getServletPath();
        if ("/association/associate".equals(path)) {
            associateDonorReceiver(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showMatchForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("receivers", associationService.getWaitingReceivers());
            String receiverId = request.getParameter("receiverId");
            if (receiverId != null && !receiverId.isEmpty()) {
                try {
                    UUID id = UUID.fromString(receiverId);
                    request.setAttribute("selectedReceiverId", id);
                    request.setAttribute("compatibleDonors", associationService.getCompatibleAvailableDonors(associationService.getWaitingReceivers().stream()
                            .filter(r -> r.getId().equals(id))
                            .findFirst()
                            .orElse(null)));
                } catch (IllegalArgumentException e) {
                    logger.warn("Invalid receiverId: {}", receiverId);
                    request.setAttribute("error", "ID du receveur invalide.");
                }
            }
            request.getRequestDispatcher("/WEB-INF/views/association/match.jsp").forward(request, response);
        } catch (Exception e) {
            logger.error("Error loading match form", e);
            request.setAttribute("error", "Erreur lors du chargement du formulaire.");
            request.getRequestDispatcher("/WEB-INF/views/association/match.jsp").forward(request, response);
        }
    }

    private void showAssociationList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("associations", associationService.getAllAssociations());
            request.getRequestDispatcher("/WEB-INF/views/association/list.jsp").forward(request, response);
        } catch (Exception e) {
            logger.error("Error fetching associations", e);
            request.setAttribute("error", "Erreur lors de la récupération des associations.");
            request.getRequestDispatcher("/WEB-INF/views/association/list.jsp").forward(request, response);
        }
    }

    private void associateDonorReceiver(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String donorId = request.getParameter("donorId");
            String receiverId = request.getParameter("receiverId");
            if (donorId == null || receiverId == null || donorId.isEmpty() || receiverId.isEmpty()) {
                throw new IllegalArgumentException("Donneur et receveur requis.");
            }
            associationService.createAssociation(UUID.fromString(donorId), UUID.fromString(receiverId));
            response.sendRedirect(request.getContextPath() + "/receiver/list");
        } catch (IllegalArgumentException e) {
            logger.error("Invalid input data", e);
            request.setAttribute("error", "Erreur : " + e.getMessage());
            showMatchForm(request, response);
        } catch (Exception e) {
            logger.error("Error creating association", e);
            request.setAttribute("error", "Erreur lors de la création de l'association.");
            showMatchForm(request, response);
        }
    }
}