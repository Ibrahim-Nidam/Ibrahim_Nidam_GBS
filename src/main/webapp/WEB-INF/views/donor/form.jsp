<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<div class="container mx-auto py-8 px-4">
    <h2 class="text-3xl font-bold text-gray-800 mb-6">${donor.id == null ? 'Ajouter un Donneur' : 'Modifier un Donneur'}</h2>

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

    <form action="${pageContext.request.contextPath}/donor/${donor.id == null ? 'add' : 'edit'}" method="post" class="bg-white p-6 rounded-lg shadow-lg max-w-2xl mx-auto">
        <c:if test="${donor.id != null}">
            <input type="hidden" name="id" value="${donor.id}" />
        </c:if>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
            <div>
                <label for="firstName" class="block text-gray-700 font-semibold mb-1">Prénom :</label>
                <input type="text" id="firstName" name="firstName" value="${donor.firstName}" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required pattern="[A-Za-zÀ-ÿ\s\-]{2,50}" title="Le prénom doit contenir entre 2 et 50 lettres." />
            </div>
            <div>
                <label for="lastName" class="block text-gray-700 font-semibold mb-1">Nom :</label>
                <input type="text" id="lastName" name="lastName" value="${donor.lastName}" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required pattern="[A-Za-zÀ-ÿ\s\-]{2,50}" title="Le nom doit contenir entre 2 et 50 lettres." />
            </div>
        </div>

        <div class="mb-4">
            <label for="cin" class="block text-gray-700 font-semibold mb-1">CIN :</label>
            <input type="text" id="cin" name="cin" value="${donor.cin}" maxlength="10" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required pattern="[A-Za-z0-9]{6,10}" title="Le CIN doit contenir entre 6 et 10 caractères alphanumériques." />
        </div>

        <div class="mb-4">
            <label for="phone" class="block text-gray-700 font-semibold mb-1">Téléphone :</label>
            <input type="tel" id="phone" name="phone" value="${donor.phoneNumber}" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required pattern="[0-9]{10}" title="Le numéro de téléphone doit contenir 10 chiffres." />
        </div>

        <div class="mb-4">
            <label for="sex" class="block text-gray-700 font-semibold mb-1">Sexe :</label>
            <select name="sex" id="sex" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required>
                <option value="">-- Choisir --</option>
                <c:forEach var="sex" items="${sexOptions}">
                    <option value="${sex}" ${donor.sex == sex ? 'selected' : ''}>${sex}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-4">
            <label for="dayOfBirth" class="block text-gray-700 font-semibold mb-1">Date de naissance :</label>
            <input type="date" id="dayOfBirth" name="dayOfBirth" value="${donor.dayOfBirth}" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required />
        </div>

        <div class="mb-4">
            <label for="bloodGroup" class="block text-gray-700 font-semibold mb-1">Groupe sanguin :</label>
            <select name="bloodGroup" id="bloodGroup" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required>
                <option value="">-- Choisir --</option>
                <c:forEach var="group" items="${bloodGroups}">
                    <option value="${group}" ${donor.bloodGroup == group ? 'selected' : ''}>${group}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-4">
            <label for="rhesus" class="block text-gray-700 font-semibold mb-1">Facteur Rhésus :</label>
            <select name="rhesus" id="rhesus" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required>
                <option value="">-- Choisir --</option>
                <c:forEach var="rhesus" items="${rhesusOptions}">
                    <option value="${rhesus}" ${donor.rhesus == rhesus ? 'selected' : ''}>${rhesus}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-4">
            <label for="weight" class="block text-gray-700 font-semibold mb-1">Poids (kg) :</label>
            <input type="number" id="weight" name="weight" value="${donor.weight}" min="30" max="150" step="0.1" class="w-full p-2 border rounded focus:outline-none focus:ring-2 focus:ring-red-400" required />
        </div>

        <div class="mb-4">
            <label class="block text-gray-700 font-semibold mb-1">Conditions médicales :</label>
            <div class="grid grid-cols-2 gap-2">
                <c:forEach var="condition" items="${medicalConditions}">
                    <c:set var="isChecked" value="false" />
                    <c:if test="${not empty donor}">
                        <c:forEach var="donorCondition" items="${donor.medicalConditions}">
                            <c:if test="${donorCondition eq condition}">
                                <c:set var="isChecked" value="true" />
                            </c:if>
                        </c:forEach>
                    </c:if>
                    <label class="flex items-center">
                        <input type="checkbox" name="medicalConditions" value="${condition}"
                            ${isChecked ? 'checked' : ''} class="mr-2" />
                            ${condition}
                    </label>
                </c:forEach>
            </div>
        </div>

        <div class="flex space-x-4">
            <button type="submit" class="bg-red-600 text-white py-2 px-6 rounded-lg font-semibold hover:bg-red-700 transition">💾 Enregistrer</button>
            <a href="${pageContext.request.contextPath}/donor/list" class="bg-gray-300 text-gray-800 py-2 px-6 rounded-lg font-semibold hover:bg-gray-400 transition">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />