<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Edit ${book.title}</title>
</head>
<body>

<div class="page-header">
    <h1>Edit Book</h1>
</div>

<div class="content-card">
    <g:form resource="${this.book}" action="update" method="PUT">
        <g:hiddenField name="id" value="${book?.id}"/>
        <g:render template="form"/>
        <g:submitButton name="update" value="Update" class="btn btn-bm-primary"/>
        <g:link action="show" id="${book.id}" class="btn btn-link">Cancel</g:link>
    </g:form>
</div>

</body>
</html>


