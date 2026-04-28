<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cabinet Médical</title>
    <style>
        body { font-family: monospace; background: white; color: black; margin: 50px; text-align: center; }
        h1 { border-bottom: 2px solid black; padding-bottom: 20px; text-transform: uppercase; }
        .menu { margin-top: 50px; display: flex; flex-wrap: wrap; justify-content: center; gap: 20px; }
        .btn { border: 2px solid black; padding: 15px 30px; text-decoration: none; color: black; font-weight: bold; text-transform: uppercase; min-width: 200px; }
        .btn:hover { background: black; color: white; }
        .admin-btn { border-color: #555; color: #555; }
        .admin-btn:hover { background: #555; color: white; }
        .user-info { position: absolute; top: 20px; right: 50px; text-align: right; }
        .logout-link { color: black; text-decoration: underline; font-size: 0.9em; }
        .creative-idea { margin-top: 60px; padding: 20px; border: 1px dashed black; font-style: italic; }
    </style>
</head>
<body>
    <div class="user-info">
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                Bienvenue, <strong>${sessionScope.user.username}</strong> | 
                <a href="auth?action=logout" class="logout-link">Déconnexion</a>
            </c:when>
            <c:otherwise>
                <a href="auth?action=login" class="btn" style="min-width: auto; padding: 10px 20px;">Connexion</a>
                <a href="auth?action=register" class="btn" style="min-width: auto; padding: 10px 20px;">Créer un Compte</a>
            </c:otherwise>
        </c:choose>
    </div>

    <h1>Gestion Cabinet Médical</h1>
    
    <div class="menu">
        <a href="patients" class="btn">Gérer les Patients</a>
        <a href="appointments" class="btn">Gérer les Rendez-vous</a>
        <a href="doctors" class="btn">Liste des Médecins</a>
        
        <c:if test="${sessionScope.user.role == 'ADMIN'}">
            <a href="doctors" class="btn admin-btn">Espace Admin (Gestion Médecins)</a>
        </c:if>
    </div>

    <div class="creative-idea">
        <strong>💡 Idée Créative :</strong> Nous avons ajouté un système de gestion des médecins avec spécialités et un module d'authentification pour sécuriser l'accès administratif.
    </div>
</body>
</html>
