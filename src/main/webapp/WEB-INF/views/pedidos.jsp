<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="pt_BR"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Meus pedidos - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
  <div class="conteudo">
    <h2>Meus pedidos</h2>

    <c:choose>
      <c:when test="${empty pedidos}">
        <div class="vazio">
          <p>Você ainda não fez nenhum pedido.</p>
          <a class="btn btn-primario" href="${ctx}/produtos">Ver produtos</a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="tabela-wrap">
          <table class="tabela">
            <thead>
            <tr>
              <th>Pedido</th>
              <th>Data</th>
              <th>Itens</th>
              <th>Total</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${pedidos}">
              <tr>
                <td>#${p.id}</td>
                <td><fmt:formatDate value="${p.dataHora}" pattern="dd/MM/yyyy HH:mm"
                                    timeZone="America/Sao_Paulo"/></td>
                <td>${p.quantidadeItens}</td>
                <td><fmt:formatNumber value="${p.total}" type="currency"/></td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </div>
        <p><a class="btn" href="${ctx}/produtos">Continuar comprando</a></p>
      </c:otherwise>
    </c:choose>
  </div>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>
