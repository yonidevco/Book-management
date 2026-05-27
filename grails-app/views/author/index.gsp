<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Authors</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>Authors</h1>
    <g:link action="create" class="btn btn-bm-primary">+ New Author</g:link>
</div>

<div class="content-card mb-3">
    <g:form action="index" method="GET" class="form-inline">
        <g:textField name="q" value="${params.q}" class="form-control mr-2" placeholder="Search name"/>
        <g:submitButton name="search" value="Search" class="btn btn-outline-primary"/>
    </g:form>
</div>

<div class="content-card">
    <p class="text-muted">${authorCount} author(s)</p>
    <table class="table table-bm table-hover">
        <thead><tr><th>Name</th><th>Email</th><th></th></tr></thead>
        <tbody>
        <g:each in="${authorList}" var="author">
            <tr>
                <td><g:link action="show" id="${author.id}">${author.name}</g:link></td>
                <td>${author.email ?: '—'}</td>
                <td><g:link action="edit" id="${author.id}" class="btn btn-sm btn-outline-secondary">Edit</g:link></td>
            </tr>
        </g:each>
        </tbody>
    </table>
</div>

</body>
</html>


