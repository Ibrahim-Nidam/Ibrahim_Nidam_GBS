<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Associer Donneur et Receveur</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<jsp:include page="/WEB-INF/views/common/navbar.jsp"/>

<div class="container mx-auto py-12 px-4">
    <h1 class="text-3xl font-bold text-red-600 mb-6 text-center">Associer Donneur et Receveur</h1>

    <!-- Display session-based messages -->
    <c:if test="${not empty sessionScope.error}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6" role="alert">
            <p>${sessionScope.error}</p>
        </div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.success}">
        <div class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4 mb-6" role="alert">
            <p>${sessionScope.success}</p>
        </div>
        <c:remove var="success" scope="session"/>
    </c:if>

    <!-- Display request-based error (for immediate errors) -->
    <c:if test="${not empty error}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6" role="alert">
            <p>${error}</p>
        </div>
    </c:if>

    <!-- Form 1: Receiver Selection (GET to refresh donors) -->
    <form action="${pageContext.request.contextPath}/association/match" method="get" class="max-w-lg mx-auto bg-white p-6 rounded-xl shadow-lg mb-4">
        <div class="mb-4">
            <label for="receiverId" class="block text-gray-700 font-semibold mb-2">Sélectionner un Receveur</label>
            <select id="receiverId" name="receiverId" onchange="this.form.submit()" class="w-full p-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                <option value="">-- Choisir un receveur --</option>
                <c:forEach var="receiver" items="${receivers}">
                    <option value="${receiver.id}" ${receiver.id == selectedReceiverId ? 'selected' : ''}>
                            ${receiver.firstName} ${receiver.lastName} (${receiver.bloodGroupNeeded} ${receiver.rhesusNeeded}, Priorité: ${receiver.priority})
                    </option>
                </c:forEach>
            </select>
        </div>
    </form>

    <!-- Form 2: Multi-Donor Selection (POST, only if receiver selected) -->
    <c:if test="${not empty selectedReceiverId}">
        <form action="${pageContext.request.contextPath}/association/associate" method="post" class="max-w-lg mx-auto bg-white p-6 rounded-xl shadow-lg">
            <input type="hidden" name="receiverId" value="${selectedReceiverId}">

            <!-- Display receiver info and progress -->
            <div class="mb-4 p-4 bg-blue-50 rounded-lg">
                <h3 class="font-semibold text-gray-800 mb-2">Receveur sélectionné:</h3>
                <p class="text-gray-700">${selectedReceiverName}</p>
                <p class="text-sm text-gray-600">Groupe sanguin: ${selectedReceiverBloodType}</p>
                <p class="text-sm text-gray-600">Priorité: ${selectedReceiverPriority}</p>
                <div class="mt-2">
                    <p class="text-sm font-semibold text-blue-700">
                        Donneurs associés: ${currentDonorCount} / ${requiredDonorCount}
                    </p>
                    <div class="w-full bg-gray-200 rounded-full h-2 mt-1">
                        <div class="bg-blue-600 h-2 rounded-full" style="width: ${(currentDonorCount * 100) / requiredDonorCount}%"></div>
                    </div>
                </div>
            </div>

            <c:if test="${currentDonorCount < requiredDonorCount}">
                <div class="mb-4">
                    <label class="block text-gray-700 font-semibold mb-2">
                        Sélectionner les Donneurs Compatibles
                        <span class="text-sm text-gray-500">(${requiredDonorCount - currentDonorCount} restant(s))</span>
                    </label>

                    <c:if test="${empty compatibleDonors}">
                        <p class="text-gray-500 italic p-4 bg-gray-50 rounded-lg">Aucun donneur compatible disponible</p>
                    </c:if>

                    <div class="space-y-2 max-h-96 overflow-y-auto">
                        <c:forEach var="donor" items="${compatibleDonors}">
                            <label class="flex items-center p-3 border rounded-lg hover:bg-gray-50 cursor-pointer transition">
                                <input type="checkbox" name="donorIds" value="${donor.id}"
                                       class="donor-checkbox w-4 h-4 text-red-600 focus:ring-red-500 border-gray-300 rounded">
                                <div class="ml-3 flex-1">
                                    <span class="font-medium text-gray-800">
                                        ${donor.firstName} ${donor.lastName}
                                    </span>
                                    <span class="text-sm text-gray-600 ml-2">
                                        (${donor.bloodGroup}${donor.rhesus})
                                    </span>
                                </div>
                            </label>
                        </c:forEach>
                    </div>
                </div>

                <div class="flex gap-4">
                    <button type="submit" id="submitBtn"
                            class="flex-1 bg-red-600 text-white font-semibold py-2 px-4 rounded-lg hover:bg-red-700 transition disabled:bg-gray-400 disabled:cursor-not-allowed">
                        Associer les donneurs sélectionnés
                    </button>
                    <button type="submit" name="finishLater" value="true"
                            class="bg-gray-500 text-white font-semibold py-2 px-4 rounded-lg hover:bg-gray-600 transition">
                        Terminer plus tard
                    </button>
                </div>
                <p id="selectionCount" class="text-sm text-gray-600 mt-2 text-center"></p>
            </c:if>

            <c:if test="${currentDonorCount >= requiredDonorCount}">
                <div class="bg-green-50 border border-green-200 rounded-lg p-4 text-center">
                    <p class="text-green-700 font-semibold mb-3">✓ Tous les donneurs requis ont été associés!</p>
                    <a href="${pageContext.request.contextPath}/receiver/list"
                       class="inline-block bg-green-600 text-white font-semibold py-2 px-6 rounded-lg hover:bg-green-700 transition">
                        Retour à la liste des receveurs
                    </a>
                </div>
            </c:if>
        </form>
    </c:if>

    <div class="text-center mt-6">
        <a href="${pageContext.request.contextPath}/association/list" class="text-blue-600 hover:underline">Voir les associations existantes</a>
    </div>
</div>

<script>
    // Limit selection based on remaining donors needed
    const checkboxes = document.querySelectorAll('.donor-checkbox');
    const submitBtn = document.getElementById('submitBtn');
    const selectionCount = document.getElementById('selectionCount');
    const maxSelections = ${requiredDonorCount - currentDonorCount};

    function updateSelection() {
        const checkedCount = document.querySelectorAll('.donor-checkbox:checked').length;

        // Update counter
        if (selectionCount) {
            selectionCount.textContent = checkedCount > 0 ?
                `${checkedCount} donneur(s) sélectionné(s) sur ${maxSelections} maximum` : '';
        }

        // Enable/disable submit button
        if (submitBtn) {
            submitBtn.disabled = checkedCount === 0;
        }

        // Disable other checkboxes if limit reached
        if (checkedCount >= maxSelections) {
            checkboxes.forEach(cb => {
                if (!cb.checked) {
                    cb.disabled = true;
                }
            });
        } else {
            checkboxes.forEach(cb => {
                cb.disabled = false;
            });
        }
    }

    checkboxes.forEach(checkbox => {
        checkbox.addEventListener('change', updateSelection);
    });

    // Initial state
    updateSelection();
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
</body>
</html>