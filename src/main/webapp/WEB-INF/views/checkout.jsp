<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="pt_BR"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="carrinho" value="${sessionScope.carrinho}"/>
<c:set var="usuario" value="${sessionScope.usuarioLogado}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Finalizar Pedido - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
  <div class="conteudo">
    <h2>Finalizar pedido</h2>
    <p>Confira os dados antes de confirmar a compra.</p>

    <c:if test="${not empty erro}">
      <div class="mensagem erro"><c:out value="${erro}"/></div>
    </c:if>

    <section class="card-info">
      <h3>Cliente</h3>
      <p><strong>Nome:</strong> <c:out value="${usuario.nome}"/></p>
      <p><strong>E-mail:</strong> <c:out value="${usuario.email}"/></p>
    </section>

    <section class="card-info">
      <h3>Itens do pedido</h3>

      <div class="tabela-wrap">
        <table class="tabela">
          <thead>
          <tr>
            <th>Produto</th>
            <th>Quantidade</th>
            <th>Preço</th>
            <th>Subtotal</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="item" items="${carrinho.itens}">
            <tr>
              <td><c:out value="${item.produto.nome}"/></td>
              <td>${item.quantidade}</td>
              <td><fmt:formatNumber value="${item.produto.preco}" type="currency"/></td>
              <td><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>

      <p class="total">Total do pedido: <fmt:formatNumber value="${carrinho.total}" type="currency"/></p>
    </section>

    <form action="${ctx}/pedidos" method="post">
      <button class="btn btn-primario" type="submit">Confirmar pedido</button>
    </form>

    <p><a href="${ctx}/carrinho">Voltar ao carrinho</a></p>
  </div>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>
