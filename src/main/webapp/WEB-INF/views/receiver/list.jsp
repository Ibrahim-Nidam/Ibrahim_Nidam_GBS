<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<main class="flex-grow">
    <div class="container mx-auto py-12 px-4">
        <!-- Page Header -->
        <div class="text-center mb-12">
            <div class="inline-block p-4 bg-gradient-to-br from-red-500 to-rose-600 rounded-2xl shadow-lg mb-4">
                <span class="text-4xl">🏥</span>
            </div>
            <h2 class="text-4xl font-bold bg-gradient-to-r from-red-600 to-rose-600 bg-clip-text text-transparent mb-2">
                Liste des Receveurs
            </h2>
            <p class="text-gray-600">Gérez et consultez tous les receveurs enregistrés dans le système</p>
        </div>

        <!-- Alert Messages -->
        <c:if test="${not empty error}">
            <div class="max-w-4xl mx-auto mb-6">
                <div class="bg-red-50 border-l-4 border-red-500 text-red-800 p-5 rounded-lg shadow-md flex items-start">
                    <span class="text-2xl mr-3">⚠️</span>
                    <div>
                        <p class="font-semibold">Erreur</p>
                        <p>${error}</p>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Filter Section -->
        <div class="bg-white rounded-2xl shadow-lg p-6 mb-8 max-w-4xl mx-auto">
            <form action="${pageContext.request.contextPath}/receiver/list" method="GET" class="flex flex-wrap items-end gap-4">
                <div class="flex-1 min-w-64">
                    <label for="priority" class="block text-gray-700 font-semibold mb-2">
                        <span class="text-xl mr-2">🔍</span>
                        Filtrer par priorité
                    </label>
                    <select name="priority" id="priority"
                            class="w-full p-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors appearance-none bg-white">
                        <option value="ALL" ${selectedPriority == 'ALL' ? 'selected' : ''}>Toutes les priorités</option>
                        <option value="CRITICAL" ${selectedPriority == 'CRITICAL' ? 'selected' : ''}>Critique</option>
                        <option value="URGENT" ${selectedPriority == 'URGENT' ? 'selected' : ''}>Urgent</option>
                        <option value="NORMAL" ${selectedPriority == 'NORMAL' ? 'selected' : ''}>Normal</option>
                    </select>
                </div>
                <button type="submit"
                        class="px-6 py-3 bg-gradient-to-r from-red-500 to-rose-600 text-white font-semibold rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 transform hover:scale-105">
                    Appliquer le filtre
                </button>
            </form>
        </div>

        <!-- Receivers Grid/Cards for mobile, Table for desktop -->
        <div class="max-w-7xl mx-auto">
            <!-- Mobile Cards View -->
            <div class="block lg:hidden space-y-4">
                <c:forEach var="receiver" items="${receivers}">
                    <div class="bg-white rounded-2xl shadow-lg p-6 hover:shadow-xl transition-shadow">
                        <div class="flex items-start justify-between mb-4">
                            <div>
                                <h3 class="text-xl font-bold text-gray-800">${receiver.firstName} ${receiver.lastName}</h3>
                                <p class="text-gray-600">CIN: ${receiver.cin}</p>
                            </div>
                            <div class="bg-gradient-to-br from-red-500 to-rose-600 text-white px-4 py-2 rounded-full font-bold text-sm shadow-lg">
                                    ${receiver.bloodGroup}${receiver.rhesus == 'POSITIVE' ? '+' : '-'}
                            </div>
                        </div>
                        <div class="grid grid-cols-2 gap-3 mb-4 text-sm">
                            <div>
                                <span class="text-gray-600">Priorité:</span>
                                <c:choose>
                                    <c:when test="${receiver.priority.toString() == 'CRITICAL'}">
                                        <span class="font-semibold ml-1 text-red-600">${receiver.priority}</span>
                                    </c:when>
                                    <c:when test="${receiver.priority.toString() == 'URGENT'}">
                                        <span class="font-semibold ml-1 text-orange-600">${receiver.priority}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="font-semibold ml-1 text-green-600">${receiver.priority}</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div>
                                <span class="text-gray-600">État:</span>
                                <span class="font-semibold ml-1">${receiver.state}</span>
                            </div>
                        </div>
                        <div class="flex gap-2">
                            <a href="${pageContext.request.contextPath}/receiver/edit?id=${receiver.id}"
                               class="flex-1 text-center px-4 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600 transition">
                                ✏️ Modifier
                            </a>
                            <a href="${pageContext.request.contextPath}/receiver/delete?id=${receiver.id}"
                               class="flex-1 text-center px-4 py-2 bg-red-500 text-white rounded-lg font-semibold hover:bg-red-600 transition"
                               onclick="return confirm('Voulez-vous vraiment supprimer ce receveur ?');">
                                🗑️ Supprimer
                            </a>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty receivers}">
                    <div class="text-center py-12 bg-white rounded-2xl shadow-lg">
                        <span class="text-6xl mb-4 block">🔍</span>
                        <p class="text-gray-500 text-lg">Aucun receveur trouvé</p>
                    </div>
                </c:if>
            </div>

            <!-- Desktop Table View -->
            <div class="hidden lg:block bg-white rounded-2xl shadow-2xl overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="min-w-full">
                        <thead>
                        <tr class="bg-gradient-to-r from-red-500 to-rose-600 text-white">
                            <th class="py-4 px-6 text-left font-bold">👤 Nom Complet</th>
                            <th class="py-4 px-6 text-left font-bold">🆔 CIN</th>
                            <th class="py-4 px-6 text-left font-bold">🩸 Groupe Sanguin</th>
                            <th class="py-4 px-6 text-left font-bold">⚡ Priorité</th>
                            <th class="py-4 px-6 text-left font-bold">📊 État</th>
                            <th class="py-4 px-6 text-center font-bold">⚙️ Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="receiver" items="${receivers}" varStatus="status">
                            <tr class="border-b border-gray-200 hover:bg-gradient-to-r hover:from-red-50 hover:to-rose-50 transition-colors ${status.index % 2 == 0 ? 'bg-gray-50' : 'bg-white'}">
                                <td class="py-4 px-6">
                                    <span class="font-semibold text-gray-800">${receiver.firstName} ${receiver.lastName}</span>
                                </td>
                                <td class="py-4 px-6 text-gray-700">${receiver.cin}</td>
                                <td class="py-4 px-6">
                                    <span class="inline-block bg-gradient-to-r from-red-500 to-rose-600 text-white px-4 py-1 rounded-full font-bold shadow-md">
                                            ${receiver.bloodGroup}${receiver.rhesus == 'POSITIVE' ? '+' : '-'}
                                    </span>
                                </td>
                                <td class="py-4 px-6">
                                    <c:choose>
                                        <c:when test="${receiver.priority.toString() == 'CRITICAL'}">
                                            <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold bg-red-100 text-red-700">
                                                🔴 ${receiver.priority}
                                            </span>
                                        </c:when>
                                        <c:when test="${receiver.priority.toString() == 'URGENT'}">
                                            <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold bg-orange-100 text-orange-700">
                                                🟠 ${receiver.priority}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold bg-green-100 text-green-700">
                                                🟢 ${receiver.priority}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-4 px-6">
                                    <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold bg-blue-100 text-blue-700">
                                            ${receiver.state}
                                    </span>
                                </td>
                                <td class="py-4 px-6">
                                    <div class="flex justify-center gap-2">
                                        <a href="${pageContext.request.contextPath}/receiver/edit?id=${receiver.id}"
                                           class="px-4 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600 transition-all transform hover:scale-105 shadow-md">
                                            ✏️ Modifier
                                        </a>
                                        <a href="${pageContext.request.contextPath}/receiver/delete?id=${receiver.id}"
                                           class="px-4 py-2 bg-red-500 text-white rounded-lg font-semibold hover:bg-red-600 transition-all transform hover:scale-105 shadow-md"
                                           onclick="return confirm('Voulez-vous vraiment supprimer ce receveur ?');">
                                            🗑️ Supprimer
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty receivers}">
                            <tr>
                                <td colspan="6" class="py-12 text-center">
                                    <span class="text-6xl mb-4 block">🔍</span>
                                    <p class="text-gray-500 text-lg">Aucun receveur trouvé</p>
                                </td>
                            </tr>
                        </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Add Receiver Button -->
        <div class="mt-8 text-center">
            <a href="${pageContext.request.contextPath}/receiver/add"
               class="inline-block px-8 py-4 bg-gradient-to-r from-red-500 to-rose-600 text-white font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105">
                <span class="text-xl mr-2">➕</span>
                Ajouter un Nouveau Receveur
            </a>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />