<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Categories</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>Categories</h1>
    <g:link action="create" class="btn btn-bm-primary">+ New Category</g:link>
</div>

<div class="content-card mb-3">
    <g:form action="index" method="GET" class="form-inline">
        <g:textField name="q" value="${params.q}" class="form-control mr-2" placeholder="Search name"/>
        <g:submitButton name="search" value="Search" class="btn btn-outline-primary"/>
    </g:form>
</div>

<div class="content-card">
    <p class="text-muted">${categoryCount} category(ies)</p>
    <table class="table table-bm table-hover">
        <thead><tr><th>Name</th><th>Description</th><th></th></tr></thead>
        <tbody>
        <g:each in="${categoryList}" var="category">
            <tr>
                <td><g:link action="show" id="${category.id}">${category.name}</g:link></td>
                <td>${category.description ?: '—'}</td>
                <td><g:link action="edit" id="${category.id}" class="btn btn-sm btn-outline-secondary">Edit</g:link></td>
            </tr>
        </g:each>
        </tbody>
    </table>
</div>

</body>
</html>


