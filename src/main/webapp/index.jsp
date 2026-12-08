<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loja Web</title>
    <link rel="stylesheet" href="${ctx}/assets/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/views/fragmentos/cabecalho.jsp"/>

<main class="secao">
    <section class="hero">
        <h2>Sua loja de equipamentos de informática</h2>
        <p>Teclados, mouses, monitores, armazenamento e muito mais.</p>
        <div class="acoes">
            <a class="btn btn-primario" href="${ctx}/produtos">Ver produtos</a>
            <a class="btn" href="${ctx}/carrinho">Meu carrinho</a>
        </div>
    </section>
</main>

<jsp:include page="/WEB-INF/views/fragmentos/rodape.jsp"/>

</body>
</html>