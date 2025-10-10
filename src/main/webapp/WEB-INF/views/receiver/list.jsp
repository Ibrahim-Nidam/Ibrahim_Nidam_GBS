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
    <table class="w-full bg-white shadow-lg rounded-lg">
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
                <td class="py-3 px-4"><c:out value="${receiver.priority}" /></td>
                <td class="py-3 px-4"><c:out value="${receiver.state}" /></td>
                <td class="py-3 px-4">
                    <a href="${pageContext.request.contextPath}/receiver/edit?id=${receiver.id}" class="text-blue-600 hover:underline">Modifier</a>
                    <a href="${pageContext.request.contextPath}/receiver/delete?id=${receiver.id}" class="text-red-600 hover:underline ml-4" onclick="return confirm('Confirmer la suppression ?')">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>