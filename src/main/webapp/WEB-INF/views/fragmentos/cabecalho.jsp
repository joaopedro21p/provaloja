<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="qtd" value="${empty sessionScope.carrinho ? 0 : sessionScope.carrinho.quantidadeTotal}"/>

<header class="topo">
  <div class="container topo-conteudo">
    <a class="logo" href="${ctx}/">Loja Web</a>

    <nav class="menu">
      <a href="${ctx}/">Início</a>
      <a href="${ctx}/produtos">Produtos</a>
      <a href="${ctx}/carrinho">Carrinho <span class="badge">${qtd}</span></a>
      <c:if test="${not empty sessionScope.usuarioLogado}">
        <a href="${ctx}/pedidos">Meus pedidos</a>
        <a href="${ctx}/admin/produtos">Gerenciar</a>
      </c:if>
    </nav>

    <div class="usuario">
      <c:choose>
        <c:when test="${not empty sessionScope.usuarioLogado}">
          <span>Olá, <c:out value="${sessionScope.usuarioLogado.nome}"/></span>
          <form action="${ctx}/logout" method="post">
            <button class="btn" type="submit">Sair</button>
          </form>
        </c:when>
        <c:otherwise>
          <a class="btn btn-primario" href="${ctx}/login">Entrar</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</header>

<c:if test="${not empty sessionScope.mensagem}">
  <div class="container">
    <div class="aviso"><c:out value="${sessionScope.mensagem}"/></div>
  </div>
  <c:remove var="mensagem" scope="session"/>
</c:if>