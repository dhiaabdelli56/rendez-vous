<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patients</title>
    <style>
        body { font-family: monospace; background: white; color: black; margin: 20px; }
        h1 { border-bottom: 2px solid black; text-transform: uppercase; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid black; padding: 10px; text-align: left; }
        th { background: black; color: white; }
        .form-box { border: 2px solid black; padding: 20px; margin-top: 30px; max-width: 500px; }
        input { width: 100%; border: 1px solid black; padding: 5px; margin-bottom: 10px; box-sizing: border-box; }
        .btn { border: 1px solid black; padding: 5px 10px; text-decoration: none; color: black; background: white; cursor: pointer; text-transform: uppercase; font-size: 12px; }
        .btn:hover { background: black; color: white; }
        .nav { margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="nav"><a href="index.jsp" class="btn">Retour Accueil</a></div>
    <h1>Liste des Patients</h1>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Nom</th><th>Prénom</th><th>Téléphone</th><th>Email</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${patients}">
                <tr>
                    <td>${p.id}</td><td>${p.nom}</td><td>${p.prenom}</td><td>${p.telephone}</td><td>${p.email}</td>
                    <td><a href="patients?action=delete&id=${p.id}" class="btn" onclick="return confirm('Supprimer ?')">Supprimer</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <div class="form-box">
        <h3>Ajouter / Modifier Patient</h3>
        <form action="patients" method="post">
            <input type="hidden" name="id" id="p_id">
            <label>Nom</label><input type="text" name="nom" required>
            <label>Prénom</label><input type="text" name="prenom" required>
            <label>Téléphone</label><input type="text" name="telephone">
            <label>Email</label><input type="email" name="email">
            <button type="submit" class="btn">Enregistrer</button>
        </form>
    </div>
</body>
</html>
