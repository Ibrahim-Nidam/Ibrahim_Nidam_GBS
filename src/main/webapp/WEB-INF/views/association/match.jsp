<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<jsp:include page="/WEB-INF/views/common/navbar.jsp"/>

<main class="flex-grow">
    <div class="container mx-auto py-12 px-4">
        <!-- Page Header -->
        <div class="text-center mb-12">
            <div class="inline-block p-4 bg-gradient-to-br from-purple-500 to-pink-600 rounded-2xl shadow-lg mb-4 animate-float">
                <span class="text-4xl">🔗</span>
            </div>
            <h2 class="text-4xl font-bold bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent mb-2">
                Associer Donneur et Receveur
            </h2>
            <p class="text-gray-600">Créez des associations compatibles entre donneurs et receveurs</p>
        </div>

        <!-- Alert Messages -->
        <div class="max-w-4xl mx-auto mb-6">
            <c:if test="${not empty sessionScope.error}">
                <div class="bg-red-50 border-l-4 border-red-500 text-red-800 p-5 rounded-lg shadow-md flex items-start mb-4">
                    <span class="text-2xl mr-3">⚠️</span>
                    <div>
                        <p class="font-semibold">Erreur</p>
                        <p>${sessionScope.error}</p>
                    </div>
                </div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <c:if test="${not empty sessionScope.success}">
                <div class="bg-green-50 border-l-4 border-green-500 text-green-800 p-5 rounded-lg shadow-md flex items-start mb-4">
                    <span class="text-2xl mr-3">✅</span>
                    <div>
                        <p class="font-semibold">Succès</p>
                        <p>${sessionScope.success}</p>
                    </div>
                </div>
                <c:remove var="success" scope="session"/>
            </c:if>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border-l-4 border-red-500 text-red-800 p-5 rounded-lg shadow-md flex items-start mb-4">
                    <span class="text-2xl mr-3">⚠️</span>
                    <div>
                        <p class="font-semibold">Erreur</p>
                        <p>${error}</p>
                    </div>
                </div>
            </c:if>
        </div>

        <!-- Receiver Selection Form -->
        <div class="max-w-4xl mx-auto mb-8">
            <div class="bg-white rounded-2xl shadow-lg overflow-hidden">
                <div class="bg-gradient-to-r from-purple-500 to-pink-600 p-6">
                    <h3 class="text-2xl font-bold text-white flex items-center">
                        <span class="text-3xl mr-3">🏥</span>
                        Étape 1: Sélectionner un Receveur
                    </h3>
                </div>
                <form action="${pageContext.request.contextPath}/association/match" method="get" class="p-6">
                    <div>
                        <label for="receiverId" class="block text-gray-700 font-semibold mb-3">
                            <span class="text-xl mr-2">👤</span>
                            Choisir un receveur
                        </label>
                        <select id="receiverId"
                                name="receiverId"
                                onchange="this.form.submit()"
                                class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-purple-500 transition-colors appearance-none bg-white">
                            <option value="">-- Sélectionnez un receveur --</option>
                            <c:forEach var="receiver" items="${receivers}">
                                <option value="${receiver.id}" ${receiver.id == selectedReceiverId ? 'selected' : ''}>
                                        ${receiver.firstName} ${receiver.lastName} -
                                        ${receiver.bloodGroupNeeded}${receiver.rhesusNeeded == 'POSITIVE' ? '+' : '-'} -
                                    Priorité: ${receiver.priority}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </form>
            </div>
        </div>

        <!-- Donor Selection Form (Only shown when receiver is selected) -->
        <c:if test="${not empty selectedReceiverId}">
            <div class="max-w-4xl mx-auto">
                <div class="bg-white rounded-2xl shadow-lg overflow-hidden">
                    <div class="bg-gradient-to-r from-purple-500 to-pink-600 p-6">
                        <h3 class="text-2xl font-bold text-white flex items-center">
                            <span class="text-3xl mr-3">🩸</span>
                            Étape 2: Associer des Donneurs Compatibles
                        </h3>
                    </div>

                    <!-- Receiver Info Card -->
                    <div class="p-6 bg-gradient-to-r from-blue-50 to-indigo-50 border-b border-gray-200">
                        <div class="flex flex-col md:flex-row md:items-center md:justify-between">
                            <div class="mb-4 md:mb-0">
                                <h4 class="font-bold text-gray-800 text-lg mb-2">📋 Receveur sélectionné</h4>
                                <p class="text-gray-700 font-semibold">${selectedReceiverName}</p>
                                <div class="flex gap-4 mt-2 text-sm">
                                    <span class="inline-block bg-gradient-to-r from-red-500 to-rose-600 text-white px-3 py-1 rounded-full font-bold">
                                            ${selectedReceiverBloodType}
                                    </span>
                                    <span class="inline-block px-3 py-1 rounded-full font-semibold ${selectedReceiverPriority == 'CRITICAL' ? 'bg-red-100 text-red-700' : selectedReceiverPriority == 'URGENT' ? 'bg-orange-100 text-orange-700' : 'bg-green-100 text-green-700'}">
                                            ${selectedReceiverPriority}
                                    </span>
                                </div>
                            </div>
                            <div class="text-center md:text-right">
                                <p class="text-sm font-semibold text-blue-700 mb-2">
                                    Progression: ${currentDonorCount} / ${requiredDonorCount} donneurs
                                </p>
                                <div class="w-64 bg-gray-200 rounded-full h-3">
                                    <div class="bg-gradient-to-r from-blue-500 to-indigo-600 h-3 rounded-full transition-all duration-500"
                                         style="width: ${(currentDonorCount * 100) / requiredDonorCount}%"></div>
                                </div>
                                <p class="text-xs text-gray-600 mt-1">
                                        ${requiredDonorCount - currentDonorCount} poche(s) restante(s)
                                </p>
                            </div>
                        </div>
                    </div>

                    <form action="${pageContext.request.contextPath}/association/associate" method="post" class="p-6">
                        <input type="hidden" name="receiverId" value="${selectedReceiverId}">

                        <c:if test="${currentDonorCount < requiredDonorCount}">
                            <div class="mb-6">
                                <label class="block text-gray-700 font-semibold mb-3">
                                    <span class="text-xl mr-2">✅</span>
                                    Sélectionner les Donneurs Compatibles
                                    <span class="text-sm font-normal text-gray-500 ml-2">
                                        (Maximum ${requiredDonorCount - currentDonorCount} donneur(s))
                                    </span>
                                </label>

                                <c:if test="${empty compatibleDonors}">
                                    <div class="text-center py-12 bg-gray-50 rounded-xl">
                                        <span class="text-6xl mb-4 block">😔</span>
                                        <p class="text-gray-500 text-lg">Aucun donneur compatible disponible pour le moment</p>
                                    </div>
                                </c:if>

                                <c:if test="${not empty compatibleDonors}">
                                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 max-h-96 overflow-y-auto pr-2">
                                        <c:forEach var="donor" items="${compatibleDonors}">
                                            <label class="donor-card flex items-center p-4 border-2 border-gray-200 rounded-xl hover:border-purple-400 hover:bg-purple-50 cursor-pointer transition-all transform hover:scale-105">
                                                <input type="checkbox"
                                                       name="donorIds"
                                                       value="${donor.id}"
                                                       class="donor-checkbox w-5 h-5 text-purple-600 focus:ring-purple-500 border-gray-300 rounded">
                                                <div class="ml-4 flex-1">
                                                    <div class="font-semibold text-gray-800">
                                                            ${donor.firstName} ${donor.lastName}
                                                    </div>
                                                    <div class="flex items-center gap-2 mt-1">
                                                        <span class="inline-block bg-gradient-to-r from-red-500 to-rose-600 text-white px-2 py-0.5 rounded-full text-xs font-bold">
                                                                ${donor.bloodGroup}${donor.rhesus == 'POSITIVE' ? '+' : '-'}
                                                        </span>
                                                        <span class="text-xs text-gray-600">Poids: ${donor.weight}kg</span>
                                                    </div>
                                                </div>
                                            </label>
                                        </c:forEach>
                                    </div>
                                    <p id="selectionCount" class="text-sm text-center text-purple-600 font-semibold mt-4"></p>
                                </c:if>
                            </div>

                            <div class="flex flex-col sm:flex-row gap-4">
                                <button type="submit"
                                        id="submitBtn"
                                        class="flex-1 px-8 py-4 bg-gradient-to-r from-purple-500 to-pink-600 text-white font-bold rounded-xl shadow-lg hover:shadow-2xl transition-all duration-300 transform hover:scale-105 disabled:opacity-50 disabled:cursor-not-allowed disabled:transform-none">
                                    <span class="text-xl mr-2">✅</span>
                                    Associer les donneurs sélectionnés
                                </button>
                                <button type="submit"
                                        name="finishLater"
                                        value="true"
                                        class="px-8 py-4 bg-gray-500 text-white font-bold rounded-xl shadow-lg hover:bg-gray-600 hover:shadow-xl transition-all duration-300 transform hover:scale-105">
                                    <span class="text-xl mr-2">⏸️</span>
                                    Terminer plus tard
                                </button>
                            </div>
                        </c:if>

                        <c:if test="${currentDonorCount >= requiredDonorCount}">
                            <div class="bg-green-50 border-2 border-green-200 rounded-xl p-8 text-center">
                                <span class="text-6xl mb-4 block">🎉</span>
                                <p class="text-green-700 font-bold text-xl mb-4">
                                    Tous les donneurs requis ont été associés avec succès!
                                </p>
                                <p class="text-green-600 mb-6">
                                    Le receveur a maintenant tous les donneurs nécessaires pour sa transfusion.
                                </p>
                                <a href="${pageContext.request.contextPath}/receiver/list"
                                   class="inline-block px-8 py-4 bg-gradient-to-r from-green-500 to-emerald-600 text-white font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105">
                                    <span class="text-xl mr-2">📋</span>
                                    Retour à la liste des receveurs
                                </a>
                            </div>
                        </c:if>
                    </form>
                </div>
            </div>
        </c:if>

        <!-- Navigation Link -->
        <div class="text-center mt-8">
            <a href="${pageContext.request.contextPath}/association/list"
               class="inline-flex items-center text-purple-600 hover:text-purple-800 font-semibold transition-colors">
                <span class="text-xl mr-2">📊</span>
                Voir toutes les associations existantes
            </a>
        </div>
    </div>
</main>

<script>
    const checkboxes = document.querySelectorAll('.donor-checkbox');
    const submitBtn = document.getElementById('submitBtn');
    const selectionCount = document.getElementById('selectionCount');
    const maxSelections = ${requiredDonorCount - currentDonorCount};

    function updateSelection() {
        const checkedCount = document.querySelectorAll('.donor-checkbox:checked').length;

        // Update counter with icon
        if (selectionCount) {
            if (checkedCount > 0) {
                selectionCount.innerHTML = `<span class="text-2xl mr-2">✅</span>${checkedCount} donneur(s) sélectionné(s) sur ${maxSelections} maximum`;
            } else {
                selectionCount.innerHTML = '<span class="text-2xl mr-2">👆</span>Veuillez sélectionner au moins un donneur';
            }
        }

        // Enable/disable submit button
        if (submitBtn) {
            submitBtn.disabled = checkedCount === 0;
        }

        // Disable other checkboxes if limit reached & add visual feedback
        if (checkedCount >= maxSelections) {
            checkboxes.forEach(cb => {
                const card = cb.closest('.donor-card');
                if (!cb.checked) {
                    cb.disabled = true;
                    if (card) {
                        card.classList.add('opacity-50', 'cursor-not-allowed');
                        card.classList.remove('hover:scale-105', 'hover:border-purple-400');
                    }
                } else {
                    if (card) {
                        card.classList.add('border-purple-500', 'bg-purple-50');
                    }
                }
            });
        } else {
            checkboxes.forEach(cb => {
                const card = cb.closest('.donor-card');
                cb.disabled = false;
                if (card) {
                    card.classList.remove('opacity-50', 'cursor-not-allowed');
                    card.classList.add('hover:scale-105', 'hover:border-purple-400');
                    if (cb.checked) {
                        card.classList.add('border-purple-500', 'bg-purple-50');
                    } else {
                        card.classList.remove('border-purple-500', 'bg-purple-50');
                    }
                }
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