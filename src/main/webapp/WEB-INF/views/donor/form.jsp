<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<main class="flex-grow">
    <div class="container mx-auto py-12 px-4">
        <!-- Page Header -->
        <div class="text-center mb-12">
            <div class="inline-block p-4 bg-gradient-to-br from-rose-500 to-red-600 rounded-2xl shadow-lg mb-4">
                <span class="text-4xl">👤</span>
            </div>
            <h2 class="text-4xl font-bold bg-gradient-to-r from-rose-600 to-red-600 bg-clip-text text-transparent mb-2">
                ${donor.id == null ? 'Nouveau Donneur' : 'Modifier le Donneur'}
            </h2>
            <p class="text-gray-600">Remplissez le formulaire ci-dessous avec les informations du donneur</p>
        </div>

        <!-- Alert Messages -->
        <div class="max-w-4xl mx-auto mb-6">
            <c:if test="${not empty errorMessage}">
                <div class="bg-red-50 border-l-4 border-red-500 text-red-800 p-5 rounded-lg shadow-md mb-4 flex items-start">
                    <span class="text-2xl mr-3">⚠️</span>
                    <div>
                        <p class="font-semibold">Erreur</p>
                        <p>${errorMessage}</p>
                    </div>
                </div>
            </c:if>
            <c:if test="${not empty successMessage}">
                <div class="bg-green-50 border-l-4 border-green-500 text-green-800 p-5 rounded-lg shadow-md mb-4 flex items-start">
                    <span class="text-2xl mr-3">✅</span>
                    <div>
                        <p class="font-semibold">Succès</p>
                        <p>${successMessage}</p>
                    </div>
                </div>
            </c:if>
        </div>

        <!-- Form Card -->
        <form action="${pageContext.request.contextPath}/donor/${donor.id == null ? 'add' : 'edit'}" method="post" class="max-w-4xl mx-auto">
            <c:if test="${donor.id != null}">
                <input type="hidden" name="id" value="${donor.id}" />
            </c:if>

            <div class="bg-white rounded-3xl shadow-2xl overflow-hidden">
                <!-- Form Header -->
                <div class="bg-gradient-to-r from-rose-500 to-red-600 p-6">
                    <h3 class="text-2xl font-bold text-white">Informations Personnelles</h3>
                </div>

                <div class="p-8">
                    <!-- Name Fields -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <div class="relative">
                            <label for="firstName" class="block text-gray-700 font-semibold mb-2">Prénom <span class="text-red-500">*</span></label>
                            <input type="text" id="firstName" name="firstName" value="${donor.firstName}"
                                   class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                   required pattern="[A-Za-zÀ-ÿ\s\-]{2,50}"
                                   title="Le prénom doit contenir entre 2 et 50 lettres."
                                   placeholder="Entrez le prénom" />
                        </div>
                        <div class="relative">
                            <label for="lastName" class="block text-gray-700 font-semibold mb-2">Nom <span class="text-red-500">*</span></label>
                            <input type="text" id="lastName" name="lastName" value="${donor.lastName}"
                                   class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                   required pattern="[A-Za-zÀ-ÿ\s\-]{2,50}"
                                   title="Le nom doit contenir entre 2 et 50 lettres."
                                   placeholder="Entrez le nom" />
                        </div>
                    </div>

                    <!-- CIN & Phone -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <div class="relative">
                            <label for="cin" class="block text-gray-700 font-semibold mb-2">CIN <span class="text-red-500">*</span></label>
                            <input type="text" id="cin" name="cin" value="${donor.cin}" maxlength="10"
                                   class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                   required pattern="[A-Za-z0-9]{6,10}"
                                   title="Le CIN doit contenir entre 6 et 10 caractères alphanumériques."
                                   placeholder="Ex: AB123456" />
                        </div>
                        <div class="relative">
                            <label for="phone" class="block text-gray-700 font-semibold mb-2">Téléphone <span class="text-red-500">*</span></label>
                            <input type="tel" id="phone" name="phone" value="${donor.phoneNumber}"
                                   class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                   required pattern="[0-9]{10}"
                                   title="Le numéro de téléphone doit contenir 10 chiffres."
                                   placeholder="0612345678" />
                        </div>
                    </div>

                    <!-- Sex & Birth Date -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <div class="relative">
                            <label for="sex" class="block text-gray-700 font-semibold mb-2">Sexe <span class="text-red-500">*</span></label>
                            <select name="sex" id="sex"
                                    class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors appearance-none bg-white"
                                    required>
                                <option value="">-- Sélectionner --</option>
                                <c:forEach var="sex" items="${sexOptions}">
                                    <option value="${sex}" ${donor.sex == sex ? 'selected' : ''}>${sex}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="relative">
                            <label for="dayOfBirth" class="block text-gray-700 font-semibold mb-2">Date de naissance <span class="text-red-500">*</span></label>
                            <input type="date" id="dayOfBirth" name="dayOfBirth" value="${donor.dayOfBirth}"
                                   class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                   required />
                        </div>
                    </div>

                    <!-- Blood Info Section -->
                    <div class="bg-gradient-to-br from-red-50 to-rose-50 rounded-2xl p-6 mb-6">
                        <h4 class="text-xl font-bold text-gray-800 mb-4 flex items-center">
                            <span class="text-2xl mr-2">🩸</span>
                            Informations Sanguines
                        </h4>
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                            <div class="relative">
                                <label for="bloodGroup" class="block text-gray-700 font-semibold mb-2">Groupe sanguin <span class="text-red-500">*</span></label>
                                <select name="bloodGroup" id="bloodGroup"
                                        class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors appearance-none bg-white"
                                        required>
                                    <option value="">-- Choisir --</option>
                                    <c:forEach var="group" items="${bloodGroups}">
                                        <option value="${group}" ${donor.bloodGroup == group ? 'selected' : ''}>${group}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="relative">
                                <label for="rhesus" class="block text-gray-700 font-semibold mb-2">Facteur Rhésus <span class="text-red-500">*</span></label>
                                <select name="rhesus" id="rhesus"
                                        class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors appearance-none bg-white"
                                        required>
                                    <option value="">-- Choisir --</option>
                                    <c:forEach var="rhesus" items="${rhesusOptions}">
                                        <option value="${rhesus}" ${donor.rhesus == rhesus ? 'selected' : ''}>${rhesus}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="relative">
                                <label for="weight" class="block text-gray-700 font-semibold mb-2">Poids (kg) <span class="text-red-500">*</span></label>
                                <input type="number" id="weight" name="weight" value="${donor.weight}"
                                       min="30" max="150" step="0.1"
                                       class="w-full p-4 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-rose-500 transition-colors"
                                       required placeholder="Ex: 70" />
                            </div>
                        </div>
                    </div>

                    <!-- Medical Conditions -->
                    <div class="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-2xl p-6 mb-8">
                        <h4 class="text-xl font-bold text-gray-800 mb-4 flex items-center">
                            <span class="text-2xl mr-2">🏥</span>
                            Conditions Médicales
                        </h4>
                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                            <c:forEach var="condition" items="${medicalConditions}">
                                <c:set var="isChecked" value="false" />
                                <c:if test="${not empty donor}">
                                    <c:forEach var="donorCondition" items="${donor.medicalConditions}">
                                        <c:if test="${donorCondition eq condition}">
                                            <c:set var="isChecked" value="true" />
                                        </c:if>
                                    </c:forEach>
                                </c:if>
                                <label class="flex items-center p-3 bg-white rounded-xl hover:bg-blue-50 transition-colors cursor-pointer border-2 border-transparent hover:border-blue-300">
                                    <input type="checkbox" name="medicalConditions" value="${condition}"
                                        ${isChecked ? 'checked' : ''} class="w-5 h-5 text-rose-600 rounded focus:ring-2 focus:ring-rose-500" />
                                    <span class="ml-3 text-gray-700 font-medium">${condition}</span>
                                </label>
                            </c:forEach>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="flex flex-wrap gap-4 justify-center">
                        <button type="submit"
                                class="px-8 py-4 bg-gradient-to-r from-rose-500 to-red-600 font-bold rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-105 flex items-center">
                            <span class="text-xl mr-2">💾</span>
                            Enregistrer
                        </button>
                        <a href="${pageContext.request.contextPath}/donor/list"
                           class="px-8 py-4 bg-gray-200 text-gray-800 font-bold rounded-full shadow-lg hover:shadow-xl transition-all duration-300 transform hover:scale-105 flex items-center">
                            <span class="text-xl mr-2">❌</span>
                            Annuler
                        </a>
                    </div>
                </div>
            </div>
        </form>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />