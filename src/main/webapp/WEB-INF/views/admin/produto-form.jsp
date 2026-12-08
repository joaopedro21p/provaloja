<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${empty produto.id ? 'Novo produto' : 'Editar produto'} - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao login-container">
  <section class="login-card">
    <div class="login-cabecalho">
      <h2>${empty produto.id ? 'Novo produto' : 'Editar produto'}</h2>
    </div>

    <c:if test="${not empty erro}">
      <div class="mensagem erro"><c:out value="${erro}"/></div>
    </c:if>

    <form action="${ctx}/admin/produtos" method="post">
      <input type="hidden" name="acao" value="salvar">
      <input type="hidden" name="id" value="${produto.id}">

      <div class="campo">
        <label for="nome">Nome</label>
        <input type="text" id="nome" name="nome" maxlength="120" required
               value="<c:out value='${produto.nome}'/>">
      </div>

      <div class="campo">
        <label for="descricao">Descrição</label>
        <input type="text" id="descricao" name="descricao" maxlength="255"
               value="<c:out value='${produto.descricao}'/>">
      </div>

      <div class="campo">
        <label for="preco">Preço (R$)</label>
        <input type="text" id="preco" name="preco" required placeholder="0,00"
               value="<c:out value='${produto.preco}'/>">
      </div>

      <button class="btn btn-primario btn-bloco" type="submit">Salvar</button>
    </form>

    <div class="login-ajuda">
      <a href="${ctx}/admin/produtos">Voltar para a lista</a>
    </div>
  </section>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>
