package com.bloodbank.controller;

import com.bloodbank.model.Receiver;
import com.bloodbank.service.AssociationService;
import com.bloodbank.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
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
            associateDonorsToReceiver(request, response);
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
                    Receiver receiver = associationService.getReceiverById(id);

                    if (receiver != null) {
                        request.setAttribute("selectedReceiverId", id);
                        request.setAttribute("selectedReceiverName",
                                receiver.getFirstName() + " " + receiver.getLastName());
                        request.setAttribute("selectedReceiverBloodType",
                                receiver.getBloodGroupNeeded() + "" + receiver.getRhesusNeeded());
                        request.setAttribute("selectedReceiverPriority", receiver.getPriority());

                        int currentCount = receiver.getAssociations().size();
                        int requiredCount = associationService.getRequiredDonors(receiver.getPriority());

                        request.setAttribute("currentDonorCount", currentCount);
                        request.setAttribute("requiredDonorCount", requiredCount);

                        // Only show donors if not yet satisfied
                        if (currentCount < requiredCount) {
                            request.setAttribute("compatibleDonors",
                                    associationService.getCompatibleAvailableDonors(receiver));
                        }
                    } else {
                        request.setAttribute("error", "Receveur introuvable.");
                    }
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

    private void associateDonorsToReceiver(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String receiverId = request.getParameter("receiverId");
            String[] donorIdsArray = request.getParameterValues("donorIds");
            String finishLater = request.getParameter("finishLater");

            // Validate receiver ID
            if (receiverId == null || receiverId.isEmpty()) {
                throw new IllegalArgumentException("ID du receveur requis.");
            }

            UUID receiverUUID = UUID.fromString(receiverId);

            // If "Finish Later" button was clicked, redirect without associating
            if ("true".equals(finishLater)) {
                logger.info("User chose to finish associations later for receiver: {}", receiverId);
                response.sendRedirect(request.getContextPath() + "/receiver/list");
                return;
            }

            // Validate donor IDs
            if (donorIdsArray == null || donorIdsArray.length == 0) {
                throw new IllegalArgumentException("Veuillez sélectionner au moins un donneur.");
            }

            // Convert donor IDs to UUID list
            List<UUID> donorIds = new ArrayList<>();
            for (String donorId : donorIdsArray) {
                donorIds.add(UUID.fromString(donorId));
            }

            logger.info("Creating {} association(s) for receiver: {}", donorIds.size(), receiverId);

            // Create associations
            associationService.createAssociations(donorIds, receiverUUID);

            // Check if receiver is now satisfied
            Receiver receiver = associationService.getReceiverById(receiverUUID);
            int currentCount = receiver.getAssociations().size();
            int requiredCount = associationService.getRequiredDonors(receiver.getPriority());

            if (currentCount >= requiredCount) {
                // Receiver is satisfied, redirect to receiver list
                logger.info("Receiver {} is now satisfied ({}/{}), redirecting to list",
                        receiverId, currentCount, requiredCount);
                response.sendRedirect(request.getContextPath() + "/receiver/list");
            } else {
                // Receiver still needs more donors, redirect back to match form with success message
                logger.info("Receiver {} needs more donors ({}/{}), staying on match form",
                        receiverId, currentCount, requiredCount);
                request.getSession().setAttribute("success",
                        String.format("%d donneur(s) associé(s) avec succès. Il reste %d donneur(s) nécessaire(s).",
                                donorIds.size(), requiredCount - currentCount));
                response.sendRedirect(request.getContextPath() + "/association/match?receiverId=" + receiverId);
            }

        } catch (IllegalArgumentException e) {
            logger.error("Invalid input data", e);
            String receiverId = request.getParameter("receiverId");
            String errorMsg = "Erreur : " + e.getMessage();
            request.getSession().setAttribute("error", errorMsg);

            if (receiverId != null && !receiverId.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/association/match?receiverId=" + receiverId);
            } else {
                response.sendRedirect(request.getContextPath() + "/association/match");
            }
        } catch (Exception e) {
            logger.error("Error creating associations", e);
            String receiverId = request.getParameter("receiverId");
            request.getSession().setAttribute("error", "Erreur lors de la création des associations.");

            if (receiverId != null && !receiverId.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/association/match?receiverId=" + receiverId);
            } else {
                response.sendRedirect(request.getContextPath() + "/association/match");
            }
        }
    }
}