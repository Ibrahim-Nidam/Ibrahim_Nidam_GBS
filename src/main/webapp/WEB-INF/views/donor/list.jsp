<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<div class="container mx-auto py-8 px-4">
    <h2 class="text-3xl font-bold text-gray-800 mb-6">📋 Liste des Donneurs</h2>

    <c:if test="${not empty errorMessage}">
        <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded" role="alert">
            <p>${errorMessage}</p>
        </div>
    </c:if>
    <c:if test="${not empty successMessage}">
        <div class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4 mb-6 rounded" role="alert">
            <p>${successMessage}</p>
        </div>
    </c:if>

    <div class="mb-4 flex justify-between items-center">
        <a href="${pageContext.request.contextPath}/donor/add" class="bg-red-600 text-white py-2 px-4 rounded-lg font-semibold hover:bg-red-700 transition">➕ Ajouter un Donneur</a>
        <input type="text" id="search" placeholder="Rechercher par nom, CIN..." class="p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" />
    </div>

    <div class="overflow-x-auto">
        <table class="w-full bg-white shadow-lg rounded-lg">
            <thead>
                <tr class="bg-red-600 text-white">
                    <th class="py-3 px-4 text-left">Nom</th>
                    <th class="py-3 px-4 text-left">CIN</th>
                    <th class="py-3 px-4 text-left">Groupe Sanguin</th>
                    <th class="py-3 px-4 text-left">Statut</th>
                    <th class="py-3 px-4 text-left">Receveur Associé</th>
                    <th class="py-3 px-4 text-left">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="donor" items="${donors}">
                    <tr class="border-b hover:bg-gray-50">
                        <td class="py-3 px-4">${donor.firstName} ${donor.lastName}</td>
                        <td class="py-3 px-4">${donor.cin}</td>
                        <td class="py-3 px-4">${donor.bloodGroup} ${donor.rhesus}</td>
                        <td class="py-3 px-4">
                            <span class="px-2 py-1 rounded ${donor.status == 'AVAILABLE' ? 'bg-green-100 text-green-800' : donor.status == 'UNAVAILABLE' ? 'bg-yellow-100 text-yellow-800' : 'bg-red-100 text-red-800'}">
                                ${donor.status}
                            </span>
                        </td>
                        <td class="py-3 px-4">
                            <c:choose>
                                <c:when test="${not empty donor.associatedReceiver}">
                                    ${donor.associatedReceiver.firstName} ${donor.associatedReceiver.lastName} (${donor.associatedReceiver.cin})
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </td>
                        <td class="py-3 px-4 flex space-x-2">
                            <a href="${pageContext.request.contextPath}/donor/edit?id=${donor.id}" class="text-blue-600 hover:text-blue-800">✏️ Modifier</a>
                            <c:if test="${empty donor.associatedReceiver}">
                                <a href="${pageContext.request.contextPath}/donor/delete?id=${donor.id}" class="text-red-600 hover:text-red-800" onclick="return confirm('Voulez-vous vraiment supprimer ce donneur ?');">🗑️ Supprimer</a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
    document.getElementById('search').addEventListener('input', function(e) {
        const searchText = e.target.value.toLowerCase();
        const rows = document.querySelectorAll('tbody tr');
        rows.forEach(row => {
            const name = row.cells[0].textContent.toLowerCase();
            const cin = row.cells[1].textContent.toLowerCase();
            row.style.display = (name.includes(searchText) || cin.includes(searchText)) ? '' : 'none';
        });
    });
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />