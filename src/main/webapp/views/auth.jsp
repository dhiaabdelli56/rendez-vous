<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authentification</title>
    <style>
        body { font-family: monospace; background: white; color: black; margin: 50px; text-align: center; }
        .auth-container { border: 2px solid black; padding: 30px; display: inline-block; width: 300px; }
        h2 { text-transform: uppercase; border-bottom: 2px solid black; padding-bottom: 10px; }
        .form-group { margin-bottom: 15px; text-align: left; }
        label { display: block; font-weight: bold; margin-bottom: 5px; text-transform: uppercase; }
        input { width: 100%; padding: 8px; border: 1px solid black; box-sizing: border-box; font-family: monospace; }
        .btn { background: black; color: white; border: none; padding: 10px 20px; cursor: pointer; text-transform: uppercase; font-weight: bold; width: 100%; font-family: monospace; margin-top: 10px; }
        .btn:hover { background: #333; }
        .toggle-link { margin-top: 15px; display: block; color: black; text-decoration: underline; cursor: pointer; }
        .msg { color: green; font-weight: bold; margin-bottom: 10px; }
        .error { color: red; font-weight: bold; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="auth-container">
        <% String action = request.getParameter("action"); 
           boolean isRegister = "register".equals(action);
        %>
        <h2><%= isRegister ? "Créer un Compte" : "Connexion" %></h2>
        
        <% if ("AccountCreated".equals(request.getParameter("msg"))) { %>
            <div class="msg">Compte créé avec succès !</div>
        <% } %>
        <% if ("InvalidCredentials".equals(request.getParameter("error"))) { %>
            <div class="error">Identifiants invalides.</div>
        <% } %>

        <form action="auth" method="post">
            <input type="hidden" name="action" value="<%= isRegister ? "register" : "login" %>">
            <div class="form-group">
                <label>Nom d'utilisateur</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Mot de passe</label>
                <input type="password" name="password" required>
            </div>
            <button type="submit" class="btn"><%= isRegister ? "S'inscrire" : "Se connecter" %></button>
        </form>

        <a href="auth?action=<%= isRegister ? "login" : "register" %>" class="toggle-link">
            <%= isRegister ? "Déjà un compte ? Se connecter" : "Pas de compte ? Créer un compte" %>
        </a>
        <br>
        <a href="index.jsp" style="color: black; text-decoration: none; font-size: 0.8em;">← Retour</a>
    </div>
</body>
</html>
