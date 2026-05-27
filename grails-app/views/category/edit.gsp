<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Edit Category</title>
</head>
<body>
<div class="page-header"><h1>Edit Category</h1></div>
<div class="content-card">
    <g:form resource="${this.category}" action="update" method="PUT">
        <g:hiddenField name="id" value="${category?.id}"/>
        <g:render template="form"/>
        <g:submitButton name="update" value="Update" class="btn btn-bm-primary"/>
        <g:link action="show" id="${category.id}" class="btn btn-link">Cancel</g:link>
    </g:form>
</div>
</body>
</html>


