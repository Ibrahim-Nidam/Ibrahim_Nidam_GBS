<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${receiver == null ? 'Ajouter' : 'Modifier'} Receveur</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<div class="container mx-auto py-8 px-4">
    <div class="bg-white p-8 rounded-xl shadow-lg max-w-2xl mx-auto">
        <h2 class="text-3xl font-bold text-red-600 mb-6">${receiver == null ? 'Nouveau Receveur' : 'Modifier Receveur'}</h2>

        <form action="${pageContext.request.contextPath}/receiver${receiver != null ? '/edit?id=' : '/add'}${receiver != null ? receiver.id : ''}" method="POST" class="space-y-4">
            <input type="hidden" name="id" value="<c:out value='${receiver.id}' />">

            <div>
                <label class="block text-gray-700 font-semibold">Prénom</label>
                <input type="text" name="firstName" value="<c:out value='${receiver.firstName}' />" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Nom</label>
                <input type="text" name="lastName" value="<c:out value='${receiver.lastName}' />" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">CIN</label>
                <input type="text" name="cin" value="<c:out value='${receiver.cin}' />" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Téléphone</label>
                <input type="tel" name="phoneNumber" value="<c:out value='${receiver.phoneNumber}' />" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Date de Naissance</label>
                <input type="date" name="dayOfBirth" value="<c:out value='${receiver.dayOfBirth}' />" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Sexe</label>
                <select name="sex" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                    <option value="MALE" ${receiver.sex == 'MALE' ? 'selected' : ''}>Homme</option>
                    <option value="FEMALE" ${receiver.sex == 'FEMALE' ? 'selected' : ''}>Femme</option>
                </select>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Groupe Sanguin</label>
                <select name="bloodGroup" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                    <option value="A" ${receiver.bloodGroup == 'A' ? 'selected' : ''}>A</option>
                    <option value="B" ${receiver.bloodGroup == 'B' ? 'selected' : ''}>B</option>
                    <option value="AB" ${receiver.bloodGroup == 'AB' ? 'selected' : ''}>AB</option>
                    <option value="O" ${receiver.bloodGroup == 'O' ? 'selected' : ''}>O</option>
                </select>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Rhésus</label>
                <select name="rhesus" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                    <option value="POSITIVE" ${receiver.rhesus == 'POSITIVE' ? 'selected' : ''}>+</option>
                    <option value="NEGATIVE" ${receiver.rhesus == 'NEGATIVE' ? 'selected' : ''}>-</option>
                </select>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold">Priorité</label>
                <select name="priority" required class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500">
                    <option value="CRITICAL" ${receiver.priority == 'CRITICAL' ? 'selected' : ''}>Critique (4 poches)</option>
                    <option value="URGENT" ${receiver.priority == 'URGENT' ? 'selected' : ''}>Urgent (3 poches)</option>
                    <option value="NORMAL" ${receiver.priority == 'NORMAL' ? 'selected' : ''}>Normal (1 poche)</option>
                </select>
            </div>

            <button type="submit" class="w-full bg-red-600 text-white py-3 rounded-lg font-semibold hover:bg-red-700 transition">Enregistrer</button>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>