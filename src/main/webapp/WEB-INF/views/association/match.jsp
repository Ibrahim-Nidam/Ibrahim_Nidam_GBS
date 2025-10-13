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

    <!-- Form 2: Donor Selection and Associate (POST, only if receiver selected) -->
    <c:if test="${not empty selectedReceiverId}">
        <form action="${pageContext.request.contextPath}/association/associate" method="post" class="max-w-lg mx-auto bg-white p-6 rounded-xl shadow-lg">
            <input type="hidden" name="receiverId" value="${selectedReceiverId}">
            <div class="mb-4">
                <label for="donorId" class="block text-gray-700 font-semibold mb-2">Sélectionner un Donneur Compatible</label>
                <select id="donorId" name="donorId" class="w-full p-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                    <option value="">-- Choisir un donneur --</option>
                    <c:forEach var="donor" items="${compatibleDonors}">
                        <option value="${donor.id}">
                                ${donor.firstName} ${donor.lastName} (${donor.bloodGroup} ${donor.rhesus})
                        </option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="w-full bg-red-600 text-white font-semibold py-2 px-4 rounded-lg hover:bg-red-700 transition">Associer</button>
        </form>
    </c:if>

    <div class="text-center mt-6">
        <a href="${pageContext.request.contextPath}/association/list" class="text-blue-600 hover:underline">Voir les associations existantes</a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
</body>
</html>