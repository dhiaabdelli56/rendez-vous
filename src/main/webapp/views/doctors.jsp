<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gestion des Médecins</title>
    <style>
        body { font-family: monospace; background: white; color: black; margin: 50px; }
        h1, h2 { border-bottom: 2px solid black; padding-bottom: 10px; text-transform: uppercase; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid black; padding: 10px; text-align: left; }
        th { background: #eee; }
        .form-box { border: 2px solid black; padding: 20px; margin-top: 40px; width: 400px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; text-transform: uppercase; }
        input { width: 100%; padding: 8px; border: 1px solid black; box-sizing: border-box; font-family: monospace; }
        .btn { background: black; color: white; border: none; padding: 10px 20px; cursor: pointer; text-transform: uppercase; font-weight: bold; font-family: monospace; }
        .btn:hover { background: #333; }
        .nav-link { display: inline-block; margin-bottom: 20px; text-decoration: none; color: black; font-weight: bold; border: 1px solid black; padding: 5px 10px; }
        .nav-link:hover { background: black; color: white; }
        .delete-link { color: black; text-decoration: underline; font-weight: bold; }
    </style>
</head>
<body>
    <a href="index.jsp" class="nav-link">← Retour Accueil</a>
    <h1>Liste des Médecins</h1>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Téléphone</th>
                <th>Spécialité</th>
                <th>Local de Travail</th>
                <th>Horaires</th>
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <th>Actions</th>
                </c:if>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="doc" items="${doctors}">
                <tr>
                    <td>${doc.id}</td>
                    <td>${doc.nom}</td>
                    <td>${doc.prenom}</td>
                    <td>${doc.telephone}</td>
                    <td>${doc.specialite}</td>
                    <td>${doc.localTravail}</td>
                    <td>${doc.tempsOuverture}</td>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <td>
                            <a href="doctors?action=delete&id=${doc.id}" class="delete-link" onclick="return confirm('Supprimer ce médecin ?')">Supprimer</a>
                        </td>
                    </c:if>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <c:if test="${sessionScope.user.role == 'ADMIN'}">
        <div class="form-box">
            <h2>Ajouter / Modifier Médecin</h2>
            <form action="doctors" method="post">
                <input type="hidden" name="id" id="docId">
                <div class="form-group">
                    <label>Nom</label>
                    <input type="text" name="nom" required>
                </div>
                <div class="form-group">
                    <label>Prénom</label>
                    <input type="text" name="prenom" required>
                </div>
                <div class="form-group">
                    <label>Téléphone</label>
                    <input type="text" name="telephone" required>
                </div>
                <div class="form-group">
                    <label>Spécialité</label>
                    <input type="text" name="specialite" required>
                </div>
                <div class="form-group">
                    <label>Local de Travail</label>
                    <input type="text" name="localTravail" required>
                </div>
                <div class="form-group">
                    <label>Horaires d'ouverture</label>
                    <input type="text" name="tempsOuverture" required placeholder="ex: 08:00 - 17:00">
                </div>
                <button type="submit" class="btn">Enregistrer</button>
            </form>
        </div>
    </c:if>
</body>
</html>
