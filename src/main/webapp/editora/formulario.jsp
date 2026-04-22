<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <title>Livraria Virtual</title>
</head>
<body>
<div align="center">
    <h1>Gerenciamento de Editoras</h1>
    <h2>
        <a href="lista">Voltar para a Lista de Editoras</a>
    </h2>
</div>

<div align="center">
    <form action="${editora != null ? 'atualizacao' : 'insercao'}" method="post">
        <table border="1">
            <caption>
                <c:choose>
                    <c:when test="${editora != null}">Edição de Editora</c:when>
                    <c:otherwise>Cadastro de Editora</c:otherwise>
                </c:choose>
            </caption>

            <c:if test="${editora != null}">
                <input type="hidden" name="id" value="${editora.id}" />
            </c:if>

            <tr>
                <td><label for="cnpj">CNPJ</label></td>
                <td><input type="text" id="cnpj" name="cnpj" size="20" required value="${editora.CNPJ}" placeholder="00.000.000/0000-00"/></td>
            </tr>
            <tr>
                <td><label for="nome">Nome da Editora</label></td>
                <td><input type="text" id="nome" name="nome" size="45" required value="${editora.nome}" /></td>
            </tr>
            <tr>
                <td colspan="2" align="center"><input type="submit" value="Salvar" /></td>
            </tr>
        </table>
    </form>
</div>
</body>
</html>