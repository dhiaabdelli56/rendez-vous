<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Rendez-vous</title>
    <style>
        body { font-family: monospace; background: white; color: black; margin: 20px; }
        h1 { border-bottom: 2px solid black; text-transform: uppercase; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid black; padding: 10px; text-align: left; }
        th { background: black; color: white; }
        .form-box { border: 2px solid black; padding: 20px; margin-top: 30px; max-width: 500px; }
        input, select, textarea { width: 100%; border: 1px solid black; padding: 5px; margin-bottom: 10px; box-sizing: border-box; font-family: monospace; }
        .btn { border: 1px solid black; padding: 5px 10px; text-decoration: none; color: black; background: white; cursor: pointer; text-transform: uppercase; font-size: 12px; }
        .btn:hover { background: black; color: white; }
        .nav { margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="nav"><a href="index.jsp" class="btn">Retour Accueil</a></div>
    <h1>Liste des Rendez-vous</h1>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Date & Heure</th><th>Patient</th><th>Description</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="rv" items="${appointments}">
                <tr>
                    <td>${rv.id}</td>
                    <td><fmt:formatDate value="${rv.dateHeure}" pattern="dd/MM/yyyy HH:mm" /></td>
                    <td>${rv.patient.prenom} ${rv.patient.nom}</td>
                    <td>${rv.description}</td>
                    <td><a href="appointments?action=delete&id=${rv.id}" class="btn" onclick="return confirm('Supprimer ?')">Supprimer</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <div class="form-box">
        <h3>Prendre un Rendez-vous</h3>
        <form action="appointments" method="post">
            <label>Patient</label>
            <select name="patientId" required>
                <c:forEach var="p" items="${patients}">
                    <option value="${p.id}">${p.prenom} ${p.nom}</option>
                </c:forEach>
            </select>
            <label>Date & Heure</label><input type="datetime-local" name="dateHeure" required>
            <label>Description</label><textarea name="description"></textarea>
            <button type="submit" class="btn">Enregistrer</button>
        </form>
    </div>
</body>
</html>
