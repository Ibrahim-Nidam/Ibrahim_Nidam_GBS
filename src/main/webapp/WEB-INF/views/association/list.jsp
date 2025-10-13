<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Associations</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<jsp:include page="/WEB-INF/views/common/navbar.jsp"/>

<div class="container mx-auto py-12 px-4">
    <h1 class="text-3xl font-bold text-red-600 mb-6 text-center">Liste des Associations</h1>

    <c:if test="${not empty error}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6" role="alert">
            <p>${error}</p>
        </div>
    </c:if>

    <div class="bg-white rounded-xl shadow-lg p-6">
        <table class="w-full table-auto">
            <thead>
            <tr class="bg-gray-200">
                <th class="px-4 py-2">Donneur</th>
                <th class="px-4 py-2">Receveur</th>
                <th class="px-4 py-2">Date d'association</th>
                <th class="px-4 py-2">Complété</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="association" items="${associations}">
                <tr class="border-b">
                    <td class="px-4 py-2">${association.donor.firstName} ${association.donor.lastName} (${association.donor.bloodGroup} ${association.donor.rhesus})</td>
                    <td class="px-4 py-2">${association.receiver.firstName} ${association.receiver.lastName} (${association.receiver.bloodGroupNeeded} ${association.receiver.rhesusNeeded})</td>
                    <td class="px-4 py-2"><fmt:formatDate value="${association.associationDateAsDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                    <td class="px-4 py-2">${association.completed ? 'Oui' : 'Non'}</td>
                </tr>
            </c:forEach>
            <c:if test="${empty associations}">
                <tr>
                    <td colspan="4" class="px-4 py-2 text-center text-gray-500">Aucune association trouvée.</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <div class="text-center mt-6">
        <a href="${pageContext.request.contextPath}/association/match" class="text-blue-600 hover:underline">Retour à l'association</a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
</body>
</html>