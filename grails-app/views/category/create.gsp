<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>New Category</title>
</head>
<body>
<div class="page-header"><h1>New Category</h1></div>
<div class="content-card">
    <g:form resource="${this.category}" action="save" method="POST">
        <g:render template="form"/>
        <g:submitButton name="create" value="Create" class="btn btn-bm-primary"/>
        <g:link action="index" class="btn btn-link">Cancel</g:link>
    </g:form>
</div>
</body>
</html>


