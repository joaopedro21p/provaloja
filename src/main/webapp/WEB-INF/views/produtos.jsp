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
    <title>Produtos - Loja Web</title>
    <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
    <div class="conteudo">
        <h2>Produtos</h2>

        <form class="busca" action="${ctx}/produtos" method="get">
            <input type="text" name="busca" placeholder="Buscar produto..."
                   value="<c:out value='${param.busca}'/>">
            <button class="btn btn-primario" type="submit">Buscar</button>
            <a class="btn" href="${ctx}/produtos">Limpar</a>
        </form>

        <c:if test="${empty produtos}">
            <div class="vazio"><p>Nenhum produto encontrado.</p></div>
        </c:if>

        <div class="grade">
            <c:forEach var="p" items="${produtos}">
                <article class="card">
                    <h3><c:out value="${p.nome}"/></h3>
                    <p><c:out value="${p.descricao}"/></p>
                    <span class="preco"><fmt:formatNumber value="${p.preco}" type="currency"/></span>
                    <form action="${ctx}/carrinho" method="post">
                        <input type="hidden" name="acao" value="adicionar">
                        <input type="hidden" name="id" value="${p.id}">
                        <button class="btn btn-primario btn-bloco" type="submit">Adicionar ao carrinho</button>
                    </form>
                </article>
            </c:forEach>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>