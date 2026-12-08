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
  <title>Gerenciar produtos - Loja Web</title>
  <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
  <div class="conteudo">
    <h2>Gerenciar produtos</h2>

    <form class="busca" action="${ctx}/admin/produtos" method="get">
      <input type="text" name="busca" placeholder="Buscar produto..."
             value="<c:out value='${param.busca}'/>">
      <button class="btn btn-primario" type="submit">Buscar</button>
      <a class="btn" href="${ctx}/admin/produtos">Limpar</a>
      <a class="btn btn-primario" href="${ctx}/admin/produtos?acao=novo">Novo produto</a>
    </form>

    <c:choose>
      <c:when test="${empty produtos}">
        <div class="vazio"><p>Nenhum produto encontrado.</p></div>
      </c:when>
      <c:otherwise>
        <div class="tabela-wrap">
          <table class="tabela">
            <thead>
            <tr>
              <th>ID</th>
              <th>Nome</th>
              <th>Descrição</th>
              <th>Preço</th>
              <th>Ações</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${produtos}">
              <tr>
                <td>${p.id}</td>
                <td><c:out value="${p.nome}"/></td>
                <td><c:out value="${p.descricao}"/></td>
                <td><fmt:formatNumber value="${p.preco}" type="currency"/></td>
                <td>
                  <form class="qtd-acoes" action="${ctx}/admin/produtos" method="post"
                        onsubmit="return confirm('Excluir este produto?');">
                    <a class="btn btn-mini" href="${ctx}/admin/produtos?acao=editar&id=${p.id}">Editar</a>
                    <input type="hidden" name="id" value="${p.id}">
                    <button class="btn btn-mini btn-perigo" type="submit" name="acao" value="excluir">Excluir</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>
