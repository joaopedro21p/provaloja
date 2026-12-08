<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="pt_BR"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="carrinho" value="${sessionScope.carrinho}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Carrinho - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
  <div class="conteudo">
    <h2>Meu carrinho</h2>

    <c:choose>
      <c:when test="${empty carrinho or carrinho.vazio}">
        <div class="vazio">
          <p>Seu carrinho está vazio.</p>
          <a class="btn btn-primario" href="${ctx}/produtos">Ver produtos</a>
        </div>
      </c:when>

      <c:otherwise>
        <div class="tabela-wrap">
          <table class="tabela">
            <thead>
            <tr>
              <th>Produto</th>
              <th>Preço</th>
              <th>Quantidade</th>
              <th>Subtotal</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${carrinho.itens}">
              <tr>
                <td><c:out value="${item.produto.nome}"/></td>
                <td><fmt:formatNumber value="${item.produto.preco}" type="currency"/></td>
                <td>
                  <form class="qtd-acoes" action="${ctx}/carrinho" method="post">
                    <input type="hidden" name="id" value="${item.produto.id}">
                    <button class="btn btn-mini" type="submit" name="acao" value="diminuir">−</button>
                    <span>${item.quantidade}</span>
                    <button class="btn btn-mini" type="submit" name="acao" value="aumentar">+</button>
                    <button class="btn btn-mini btn-perigo" type="submit" name="acao" value="remover">Remover</button>
                  </form>
                </td>
                <td><fmt:formatNumber value="${item.subtotal}" type="currency"/></td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </div>

        <div class="resumo">
          <span class="total">Total: <fmt:formatNumber value="${carrinho.total}" type="currency"/></span>

          <div class="acoes">
            <a class="btn" href="${ctx}/produtos">Continuar comprando</a>

            <form action="${ctx}/carrinho" method="post"
                  onsubmit="return confirm('Esvaziar o carrinho?');">
              <input type="hidden" name="acao" value="limpar">
              <button class="btn btn-perigo" type="submit">Esvaziar</button>
            </form>

            <form action="${ctx}/checkout" method="get">
              <button class="btn btn-primario" type="submit">Finalizar compra</button>
            </form>
          </div>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>