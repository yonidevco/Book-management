<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Edit Author</title>
</head>
<body>
<div class="page-header"><h1>Edit Author</h1></div>
<div class="content-card">
    <g:form resource="${this.author}" action="update" method="PUT">
        <g:hiddenField name="id" value="${author?.id}"/>
        <g:render template="form"/>
        <g:submitButton name="update" value="Update" class="btn btn-bm-primary"/>
        <g:link action="show" id="${author.id}" class="btn btn-link">Cancel</g:link>
    </g:form>
</div>
</body>
</html>


