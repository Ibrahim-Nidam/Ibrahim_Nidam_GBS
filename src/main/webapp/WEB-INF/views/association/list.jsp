<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Associations</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <style>
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        .animate-float { animation: float 3s ease-in-out infinite; }
        .association-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.9), rgba(243,244,246,0.9));
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .association-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }
    </style>
</head>
<body class="bg-gray-50 font-sans">
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<jsp:include page="/WEB-INF/views/common/navbar.jsp"/>

<main class="flex-grow">
    <div class="container mx-auto py-12 px-4">
        <!-- Page Header -->
        <div class="text-center mb-12">
            <div class="inline-block p-4 bg-gradient-to-br from-emerald-500 to-teal-600 rounded-2xl shadow-lg mb-4 animate-float">
                <span class="text-4xl">📊</span>
            </div>
            <h2 class="text-4xl font-bold bg-gradient-to-r from-emerald-600 to-teal-600 bg-clip-text text-transparent mb-2">
                Liste des Associations
            </h2>
            <p class="text-gray-600">Historique complet des associations entre donneurs et receveurs</p>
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

        <!-- Associations Grid -->
        <div class="max-w-7xl mx-auto grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <c:forEach var="association" items="${associations}">
                <div class="association-card rounded-2xl shadow-lg p-6">
                    <div class="flex flex-col items-center text-center">
                        <!-- Donor and Receiver Pair -->
                        <div class="w-full mb-4">
                            <div class="flex items-center justify-between">
                                <div>
                                    <span class="text-xs font-semibold text-gray-500 uppercase">Donneur</span>
                                    <p class="text-lg font-bold text-gray-800">
                                            ${association.donor.firstName} ${association.donor.lastName}
                                    </p>
                                    <span class="inline-block bg-gradient-to-r from-blue-500 to-indigo-600 text-white px-3 py-1 rounded-full text-xs font-bold mt-1">
                                            ${association.donor.bloodGroup}${association.donor.rhesus == 'POSITIVE' ? '+' : '-'}
                                    </span>
                                </div>
                                <span class="text-2xl text-emerald-500 mx-4">↔️</span>
                                <div>
                                    <span class="text-xs font-semibold text-gray-500 uppercase">Receveur</span>
                                    <p class="text-lg font-bold text-gray-800">
                                            ${association.receiver.firstName} ${association.receiver.lastName}
                                    </p>
                                    <span class="inline-block bg-gradient-to-r from-red-500 to-rose-600 text-white px-3 py-1 rounded-full text-xs font-bold mt-1">
                                            ${association.receiver.bloodGroupNeeded}${association.receiver.rhesusNeeded == 'POSITIVE' ? '+' : '-'}
                                    </span>
                                </div>
                            </div>
                        </div>
                        <!-- Date -->
                        <div class="w-full border-t border-gray-200 pt-3">
                            <span class="text-xs text-gray-500">Date d'association</span>
                            <p class="text-sm font-semibold text-gray-700">
                                <fmt:formatDate value="${association.associationDateAsDate}" pattern="dd/MM/yyyy 'à' HH:mm"/>
                            </p>
                        </div>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty associations}">
                <div class="col-span-full text-center py-12 bg-gray-50 rounded-2xl shadow-lg">
                    <span class="text-6xl mb-4 block">📭</span>
                    <p class="text-gray-500 text-lg">Aucune association trouvée</p>
                </div>
            </c:if>
        </div>

        <!-- Back Link -->
        <div class="text-center mt-8">
            <a href="${pageContext.request.contextPath}/association/match" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-emerald-500 to-teal-600 font-semibold rounded-full hover:from-emerald-600 hover:to-teal-700 transition-colors">
                <span class="mr-2">↩️</span> Retour à l'association
            </a>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
</body>
</html>