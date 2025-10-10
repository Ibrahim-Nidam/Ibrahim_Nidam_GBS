<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Receveurs</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<div class="container mx-auto py-8 px-4">
    <h2 class="text-3xl font-bold text-red-600 mb-6">Liste des Receveurs</h2>

    <!-- Filter Form -->
    <form action="${pageContext.request.contextPath}/receiver/list" method="GET" class="mb-6">
        <label for="priority" class="text-gray-700 font-semibold mr-2">Filtrer par priorité :</label>
        <select name="priority" id="priority" class="px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            <option value="ALL" ${selectedPriority == 'ALL' ? 'selected' : ''}>Tous</option>
            <option value="CRITICAL" ${selectedPriority == 'CRITICAL' ? 'selected' : ''}>Critique</option>
            <option value="URGENT" ${selectedPriority == 'URGENT' ? 'selected' : ''}>Urgent</option>
            <option value="NORMAL" ${selectedPriority == 'NORMAL' ? 'selected' : ''}>Normal</option>
        </select>
        <button type="submit" class="ml-4 bg-red-600 text-white py-2 px-4 rounded-lg font-semibold hover:bg-red-700 transition">Filtrer</button>
    </form>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <p class="text-red-600 text-center">${error}</p>
    </c:if>

    <!-- Receivers Table -->
    <c:if test="${empty receivers}">
        <p class="text-gray-600 text-center">Aucun receveur trouvé.</p>
    </c:if>
    <c:if test="${not empty receivers}">
        <table class="w-full bg-white shadow-lg rounded-lg" aria-label="Liste des receveurs">
            <thead>
            <tr class="bg-gray-200 text-left">
                <th class="py-3 px-4">Nom</th>
                <th class="py-3 px-4">Prénom</th>
                <th class="py-3 px-4">Groupe Sanguin</th>
                <th class="py-3 px-4">Rhésus</th>
                <th class="py-3 px-4">Priorité</th>
                <th class="py-3 px-4">État</th>
                <th class="py-3 px-4">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="receiver" items="${receivers}">
                <tr class="border-b">
                    <td class="py-3 px-4"><c:out value="${receiver.lastName}" /></td>
                    <td class="py-3 px-4"><c:out value="${receiver.firstName}" /></td>
                    <td class="py-3 px-4"><c:out value="${receiver.bloodGroup}" /></td>
                    <td class="py-3 px-4"><c:out value="${receiver.rhesus}" /></td>
                    <td class="py-3 px-4">
                        <c:choose>
                            <c:when test="${receiver.priority == 'CRITICAL'}">
                                <span class="text-red-600 font-semibold"><c:out value="${receiver.priority}" /></span>
                            </c:when>
                            <c:when test="${receiver.priority == 'URGENT'}">
                                <span class="text-orange-600 font-semibold"><c:out value="${receiver.priority}" /></span>
                            </c:when>
                            <c:otherwise>
                                <span class="text-green-600 font-semibold"><c:out value="${receiver.priority}" /></span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="py-3 px-4"><c:out value="${receiver.state}" /></td>
                    <td class="py-3 px-4">
                        <a href="${pageContext.request.contextPath}/receiver/edit?id=${receiver.id}" class="text-blue-600 hover:underline">Modifier</a>
                        <a href="${pageContext.request.contextPath}/receiver/delete?id=${receiver.id}" class="text-red-600 hover:underline ml-4" onclick="return confirm('Confirmer la suppression ?')">Supprimer</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:if>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>