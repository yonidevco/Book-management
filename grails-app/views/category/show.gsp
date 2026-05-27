<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>${category.name}</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>${category.name}</h1>
    <g:link action="index" class="btn btn-link">Back</g:link>
</div>

<div class="content-card mb-3">
    <p>${category.description ?: 'No description.'}</p>
    <g:form action="delete" method="DELETE" class="mt-3">
        <g:hiddenField name="id" value="${category.id}"/>
        <g:submitButton name="delete" value="Delete Category" class="btn btn-danger"
                        onclick="return confirm('Delete this category?');"/>
    </g:form>
</div>

<g:if test="${books}">
    <div class="content-card">
        <h5>Books in this category</h5>
        <ul class="list-unstyled mb-0">
            <g:each in="${books}" var="b">
                <li><g:link controller="book" action="show" id="${b.id}">${b.title}</g:link></li>
            </g:each>
        </ul>
    </div>
</g:if>

</body>
</html>


