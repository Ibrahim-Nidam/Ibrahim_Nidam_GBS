<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Banque de Sang - Accueil</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp" />
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

<!-- Hero Section -->
<section class="bg-gradient-to-r from-red-600 to-red-400 text-white py-16">
    <div class="container mx-auto text-center">
        <h1 class="text-4xl md:text-5xl font-extrabold mb-4">🩸 Système de Gestion de Banque de Sang</h1>
        <p class="text-lg md:text-xl text-gray-100 mb-8">Gérez efficacement les donneurs et receveurs de sang avec une interface simple et intuitive.</p>
        <a href="${pageContext.request.contextPath}/donor/add" class="inline-block bg-white text-red-600 font-semibold py-3 px-6 rounded-lg shadow-md hover:bg-gray-200 transition">Ajouter un Donneur</a>
    </div>
</section>

<!-- Main Content -->
<div class="container mx-auto py-12 px-4">
    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <!-- Card 1: Nouveau Donneur -->
        <a href="${pageContext.request.contextPath}/donor/add" class="block p-6 bg-white rounded-xl shadow-lg hover:shadow-xl transition transform hover:-translate-y-1">
            <h3 class="text-2xl font-bold text-red-600 mb-3">➕ Nouveau Donneur</h3>
            <p class="text-gray-600">Enregistrez un nouveau donneur de sang pour contribuer à sauver des vies.</p>
        </a>

        <!-- Card 2: Liste des Donneurs -->
        <a href="${pageContext.request.contextPath}/donor/list" class="block p-6 bg-white rounded-xl shadow-lg hover:shadow-xl transition transform hover:-translate-y-1">
            <h3 class="text-2xl font-bold text-blue-600 mb-3">📋 Liste des Donneurs</h3>
            <p class="text-gray-600">Consultez la liste complète des donneurs enregistrés dans le système.</p>
        </a>

        <!-- Card 3: Nouveau Receveur -->
        <a href="${pageContext.request.contextPath}/receiver/add" class="block p-6 bg-white rounded-xl shadow-lg hover:shadow-xl transition transform hover:-translate-y-1">
            <h3 class="text-2xl font-bold text-purple-600 mb-3">➕ Nouveau Receveur</h3>
            <p class="text-gray-600">Enregistrez un nouveau receveur en besoin de sang.</p>
        </a>

        <!-- Card 4: Liste des Receveurs -->
        <a href="${pageContext.request.contextPath}/receiver/list" class="block p-6 bg-white rounded-xl shadow-lg hover:shadow-xl transition transform hover:-translate-y-1">
            <h3 class="text-2xl font-bold text-orange-600 mb-3">📋 Liste des Receveurs</h3>
            <p class="text-gray-600">Consultez la liste des receveurs triée par priorité.</p>
        </a>

        <!-- Card 5: Associations -->
        <a href="${pageContext.request.contextPath}/association/match" class="block p-6 bg-white rounded-xl shadow-lg hover:shadow-xl transition transform hover:-translate-y-1">
            <h3 class="text-2xl font-bold text-green-600 mb-3">🔗 Associations</h3>
            <p class="text-gray-600">Gérez les associations entre donneurs et receveurs de sang.</p>
        </a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>