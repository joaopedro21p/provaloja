<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<footer>
  <div class="container">
    Loja Web
    <div class="rodape-info">
      Aplicação iniciada em:
      <fmt:formatDate value="${applicationScope.inicioAplicacao}" pattern="dd/MM/yyyy HH:mm:ss"
                      timeZone="America/Sao_Paulo"/>
      &middot; Sessões ativas: ${applicationScope.sessoesAtivas}
    </div>
  </div>
</footer>
