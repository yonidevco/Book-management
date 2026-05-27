<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>${book.title}</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>${book.title}</h1>
    <div>
        <g:link action="edit" id="${book.id}" class="btn btn-outline-secondary">Edit</g:link>
        <g:link action="index" class="btn btn-link">Back</g:link>
    </div>
</div>

<div class="content-card">
    <dl class="row">
        <dt class="col-sm-3">ISBN</dt><dd class="col-sm-9">${book.isbn}</dd>
        <dt class="col-sm-3">Author</dt><dd class="col-sm-9"><g:link controller="author" action="show" id="${book.author?.id}">${book.author?.name}</g:link></dd>
        <dt class="col-sm-3">Category</dt><dd class="col-sm-9"><g:link controller="category" action="show" id="${book.category?.id}">${book.category?.name}</g:link></dd>
        <dt class="col-sm-3">Price</dt><dd class="col-sm-9"><g:formatNumber number="${book.price}" type="currency" currencyCode="USD"/></dd>
        <dt class="col-sm-3">Pages</dt><dd class="col-sm-9">${book.pages ?: '—'}</dd>
        <dt class="col-sm-3">Published</dt><dd class="col-sm-9">${book.publishedDate ?: '—'}</dd>
        <dt class="col-sm-3">Status</dt><dd class="col-sm-9"><g:render template="statusBadge" model="[status: book.status]"/></dd>
        <dt class="col-sm-3">Description</dt><dd class="col-sm-9">${book.description ?: '—'}</dd>
    </dl>
    <g:form action="delete" method="DELETE" class="mt-3">
        <g:hiddenField name="id" value="${book.id}"/>
        <g:submitButton name="delete" value="Delete Book" class="btn btn-danger"
                        onclick="return confirm('Delete this book?');"/>
    </g:form>
</div>

</body>
</html>


