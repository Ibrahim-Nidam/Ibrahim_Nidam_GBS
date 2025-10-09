<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<div class="container mx-auto py-8 px-4">
    <h2 class="text-3xl font-bold text-gray-800 mb-6">Liste des Donneurs</h2>

    <c:if test="${not empty errorMessage}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded" role="alert">
            <p>${errorMessage}</p>
        </div>
    </c:if>

    <!-- Status Filter Form -->
    <form action="${pageContext.request.contextPath}/donor/list" method="get" class="mb-6">
        <label for="status" class="text-gray-700 font-semibold mr-2">Filtrer par statut :</label>
        <select name="status" id="status" class="p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400">
            <option value="">Tous</option>
            <c:forEach var="status" items="${statusOptions}">
                <option value="${status}" ${param.status == status ? 'selected' : ''}>${status}</option>
            </c:forEach>
        </select>
        <button type="submit" class="ml-2 bg-red-600 text-white py-2 px-4 rounded-lg font-semibold hover:bg-red-700 transition">Filtrer</button>
    </form>

    <!-- Donors Table -->
    <div class="overflow-x-auto">
        <table class="min-w-full bg-white rounded-lg shadow-lg">
            <thead>
            <tr class="bg-red-600 text-white">
                <th class="py-3 px-4 text-left">Nom</th>
                <th class="py-3 px-4 text-left">CIN</th>
                <th class="py-3 px-4 text-left">Groupe Sanguin</th>
                <th class="py-3 px-4 text-left">Poids (kg)</th>
                <th class="py-3 px-4 text-left">Statut</th>
                <th class="py-3 px-4 text-left">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="donor" items="${donors}">
                <tr class="border-b hover:bg-gray-100">
                    <td class="py-3 px-4">${donor.firstName} ${donor.lastName}</td>
                    <td class="py-3 px-4">${donor.cin}</td>
                    <td class="py-3 px-4">${donor.bloodGroup}${donor.rhesus == 'POSITIVE' ? '+' : '-'}</td>
                    <td class="py-3 px-4">${donor.weight}</td>
                    <td class="py-3 px-4">${donor.status}</td>
                    <td class="py-3 px-4">
                        <a href="${pageContext.request.contextPath}/donor/edit?id=${donor.id}" class="text-blue-600 hover:underline mr-2">Modifier</a>
                        <a href="${pageContext.request.contextPath}/donor/delete?id=${donor.id}" class="text-red-600 hover:underline" onclick="return confirm('Voulez-vous vraiment supprimer ce donneur ?');">Supprimer</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty donors}">
                <tr>
                    <td colspan="6" class="py-3 px-4 text-center text-gray-500">Aucun donneur trouvé.</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <div class="mt-6">
        <a href="${pageContext.request.contextPath}/donor/add" class="bg-red-600 text-white py-2 px-6 rounded-lg font-semibold hover:bg-red-700 transition">Ajouter un Donneur</a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />