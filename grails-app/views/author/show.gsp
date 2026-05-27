<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>${author.name}</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>${author.name}</h1>
    <g:link action="index" class="btn btn-link">Back</g:link>
</div>

<div class="content-card mb-3">
    <dl class="row mb-0">
        <dt class="col-sm-2">Email</dt><dd class="col-sm-10">${author.email ?: '—'}</dd>
        <dt class="col-sm-2">Bio</dt><dd class="col-sm-10">${author.bio ?: '—'}</dd>
    </dl>
    <g:form action="delete" method="DELETE" class="mt-3">
        <g:hiddenField name="id" value="${author.id}"/>
        <g:submitButton name="delete" value="Delete Author" class="btn btn-danger"
                        onclick="return confirm('Delete this author?');"/>
    </g:form>
</div>

<g:if test="${books}">
    <div class="content-card">
        <h5>Books by this author</h5>
        <ul class="list-unstyled mb-0">
            <g:each in="${books}" var="b">
                <li><g:link controller="book" action="show" id="${b.id}">${b.title}</g:link></li>
            </g:each>
        </ul>
    </div>
</g:if>

</body>
</html>


