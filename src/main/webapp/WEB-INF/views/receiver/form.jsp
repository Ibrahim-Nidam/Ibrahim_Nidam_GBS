<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<main class="flex-grow">
    <div class="container mx-auto py-12 px-4">
        <!-- Page Header -->
        <div class="text-center mb-12">
            <div class="inline-block p-4 bg-gradient-to-br from-red-500 to-rose-600 rounded-2xl shadow-lg mb-4 animate-float">
                <span class="text-4xl">${receiver == null ? '➕' : '✏️'}</span>
            </div>
            <h2 class="text-4xl font-bold bg-gradient-to-r from-red-600 to-rose-600 bg-clip-text text-transparent mb-2">
                ${receiver == null ? 'Nouveau Receveur' : 'Modifier Receveur'}
            </h2>
            <p class="text-gray-600">Remplissez le formulaire ci-dessous pour ${receiver == null ? 'ajouter un nouveau receveur' : 'modifier les informations du receveur'}</p>
        </div>

        <!-- Form Container -->
        <div class="max-w-4xl mx-auto bg-white rounded-2xl shadow-2xl overflow-hidden">
            <div class="bg-gradient-to-r from-red-500 to-rose-600 p-6">
                <h3 class="text-2xl font-bold text-white flex items-center">
                    <span class="text-3xl mr-3">📋</span>
                    Informations du Receveur
                </h3>
            </div>

            <form action="${pageContext.request.contextPath}/receiver${receiver != null ? '/edit?id=' : '/add'}${receiver != null ? receiver.id : ''}"
                  method="POST"
                  class="p-8">
                <input type="hidden" name="id" value="<c:out value='${receiver.id}' />">

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                    <!-- First Name -->
                    <div class="form-group">
                        <label for="firstName" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">👤</span>
                            Prénom
                        </label>
                        <input type="text"
                               id="firstName"
                               name="firstName"
                               value="<c:out value='${receiver.firstName}' />"
                               required
                               class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors">
                    </div>

                    <!-- Last Name -->
                    <div class="form-group">
                        <label for="lastName" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">👤</span>
                            Nom
                        </label>
                        <input type="text"
                               id="lastName"
                               name="lastName"
                               value="<c:out value='${receiver.lastName}' />"
                               required
                               class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors">
                    </div>

                    <!-- CIN -->
                    <div class="form-group">
                        <label for="cin" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">🆔</span>
                            CIN
                        </label>
                        <input type="text"
                               id="cin"
                               name="cin"
                               value="<c:out value='${receiver.cin}' />"
                               required
                               class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors">
                    </div>

                    <!-- Phone Number -->
                    <div class="form-group">
                        <label for="phoneNumber" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">📱</span>
                            Téléphone
                        </label>
                        <input type="tel"
                               id="phoneNumber"
                               name="phoneNumber"
                               value="<c:out value='${receiver.phoneNumber}' />"
                               class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors">
                    </div>

                    <!-- Date of Birth -->
                    <div class="form-group">
                        <label for="dayOfBirth" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">📅</span>
                            Date de Naissance
                        </label>
                        <input type="date"
                               id="dayOfBirth"
                               name="dayOfBirth"
                               value="<c:out value='${receiver.dayOfBirth}' />"
                               required
                               class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors">
                    </div>

                    <!-- Sex -->
                    <div class="form-group">
                        <label for="sex" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">⚧️</span>
                            Sexe
                        </label>
                        <select id="sex"
                                name="sex"
                                required
                                class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors appearance-none bg-white">
                            <option value="">Sélectionnez le sexe</option>
                            <option value="MALE" ${receiver.sex == 'MALE' ? 'selected' : ''}>Homme</option>
                            <option value="FEMALE" ${receiver.sex == 'FEMALE' ? 'selected' : ''}>Femme</option>
                        </select>
                    </div>

                    <!-- Blood Group -->
                    <div class="form-group">
                        <label for="bloodGroup" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">🩸</span>
                            Groupe Sanguin
                        </label>
                        <select id="bloodGroup"
                                name="bloodGroup"
                                required
                                class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors appearance-none bg-white">
                            <option value="">Sélectionnez le groupe</option>
                            <option value="A" ${receiver.bloodGroup == 'A' ? 'selected' : ''}>A</option>
                            <option value="B" ${receiver.bloodGroup == 'B' ? 'selected' : ''}>B</option>
                            <option value="AB" ${receiver.bloodGroup == 'AB' ? 'selected' : ''}>AB</option>
                            <option value="O" ${receiver.bloodGroup == 'O' ? 'selected' : ''}>O</option>
                        </select>
                    </div>

                    <!-- Rhesus -->
                    <div class="form-group">
                        <label for="rhesus" class="block text-gray-700 font-semibold mb-2">
                            <span class="text-xl mr-2">🔬</span>
                            Rhésus
                        </label>
                        <select id="rhesus"
                                name="rhesus"
                                required
                                class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors appearance-none bg-white">
                            <option value="">Sélectionnez le rhésus</option>
                            <option value="POSITIVE" ${receiver.rhesus == 'POSITIVE' ? 'selected' : ''}>Positif (+)</option>
                            <option value="NEGATIVE" ${receiver.rhesus == 'NEGATIVE' ? 'selected' : ''}>Négatif (-)</option>
                        </select>
                    </div>
                </div>

                <!-- Priority (Full Width) -->
                <div class="mb-8">
                    <label for="priority" class="block text-gray-700 font-semibold mb-2">
                        <span class="text-xl mr-2">⚡</span>
                        Niveau de Priorité
                    </label>
                    <select id="priority"
                            name="priority"
                            required
                            class="w-full px-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-red-500 transition-colors appearance-none bg-white">
                        <option value="">Sélectionnez la priorité</option>
                        <option value="CRITICAL" ${receiver.priority == 'CRITICAL' ? 'selected' : ''}>🔴 Critique (4 poches de sang requises)</option>
                        <option value="URGENT" ${receiver.priority == 'URGENT' ? 'selected' : ''}>🟠 Urgent (3 poches de sang requises)</option>
                        <option value="NORMAL" ${receiver.priority == 'NORMAL' ? 'selected' : ''}>🟢 Normal (1 poche de sang requise)</option>
                    </select>
                </div>

                <!-- Action Buttons -->
                <div class="flex flex-col sm:flex-row gap-4">
                    <button type="submit"
                            class="flex-1 px-8 py-4 bg-gradient-to-r from-red-500 to-rose-600 text-white font-bold rounded-xl shadow-lg hover:shadow-2xl transition-all duration-300 transform hover:scale-105">
                        <span class="text-xl mr-2">${receiver == null ? '➕' : '💾'}</span>
                        ${receiver == null ? 'Ajouter le Receveur' : 'Enregistrer les Modifications'}
                    </button>
                    <a href="${pageContext.request.contextPath}/receiver/list"
                       class="flex-1 text-center px-8 py-4 bg-gray-500 text-white font-bold rounded-xl shadow-lg hover:bg-gray-600 hover:shadow-xl transition-all duration-300 transform hover:scale-105">
                        <span class="text-xl mr-2">❌</span>
                        Annuler
                    </a>
                </div>
            </form>
        </div>

        <!-- Info Card -->
        <div class="max-w-4xl mx-auto mt-8 bg-blue-50 border-l-4 border-blue-500 p-6 rounded-lg">
            <div class="flex items-start">
                <span class="text-3xl mr-4">ℹ️</span>
                <div>
                    <h4 class="font-bold text-blue-900 mb-2">Information sur les niveaux de priorité</h4>
                    <ul class="text-blue-800 space-y-1 text-sm">
                        <li><strong>Critique:</strong> Nécessite 4 poches de sang - Cas d'urgence vitale</li>
                        <li><strong>Urgent:</strong> Nécessite 3 poches de sang - Intervention rapide requise</li>
                        <li><strong>Normal:</strong> Nécessite 1 poche de sang - Procédure standard</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />