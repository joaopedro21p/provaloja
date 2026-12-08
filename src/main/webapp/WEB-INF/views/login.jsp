<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao login-container">
  <section class="login-card">
    <div class="login-cabecalho">
      <div class="login-icone">👤</div>
      <h2>Entre na sua conta</h2>
      <p>Informe seu e-mail e senha para continuar.</p>
    </div>

    <c:if test="${not empty erro}">
      <div class="mensagem erro">
        <c:out value="${erro}"/>
      </div>
    </c:if>

    <form action="${ctx}/login" method="post">
      <div class="campo">
        <label for="email">E-mail</label>
        <input type="email" id="email" name="email"
               value="<c:out value='${param.email}'/>"
               placeholder="Digite seu e-mail"
               autocomplete="username" required>
      </div>

      <div class="campo">
        <label for="senha">Senha</label>
        <input type="password" id="senha" name="senha"
               placeholder="Digite sua senha"
               autocomplete="current-password" required>
      </div>

      <button class="btn btn-primario btn-bloco" type="submit">Entrar</button>
    </form>

    <div class="login-ajuda">
      <p>Entre com sua conta para acessar os recursos da Loja Web.</p>
    </div>
  </section>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>