<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Books</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>Books</h1>
    <g:link action="create" class="btn btn-bm-primary">+ New Book</g:link>
</div>

<div class="content-card mb-3">
    <g:form action="index" method="GET" class="form-inline flex-wrap">
        <g:textField name="q" value="${params.q}" class="form-control mr-2 mb-2" placeholder="Search title or ISBN"/>
        <g:select name="status" from="${statusList}" value="${params.status}" class="form-control mr-2 mb-2"
                  noSelection="['': 'All statuses']"/>
        <g:select name="authorId" from="${authorList}" optionKey="id" optionValue="name" value="${params.authorId}"
                  class="form-control mr-2 mb-2" noSelection="['': 'All authors']"/>
        <g:select name="categoryId" from="${categoryList}" optionKey="id" optionValue="name" value="${params.categoryId}"
                  class="form-control mr-2 mb-2" noSelection="['': 'All categories']"/>
        <g:submitButton name="search" value="Filter" class="btn btn-outline-primary mb-2"/>
    </g:form>
</div>

<div class="content-card">
    <p class="text-muted">${bookCount} book(s) found</p>
    <table class="table table-bm table-hover">
        <thead>
        <tr>
            <th>Title</th>
            <th>ISBN</th>
            <th>Author</th>
            <th>Category</th>
            <th>Price</th>
            <th>Status</th>
            <th></th>
        </tr>
        </thead>
        <tbody>
        <g:each in="${bookList}" var="book">
            <tr>
                <td><g:link action="show" id="${book.id}">${book.title}</g:link></td>
                <td>${book.isbn}</td>
                <td>${book.author?.name}</td>
                <td>${book.category?.name}</td>
                <td><g:formatNumber number="${book.price}" type="currency" currencyCode="USD"/></td>
                <td><g:render template="statusBadge" model="[status: book.status]"/></td>
                <td class="text-nowrap">
                    <g:link action="edit" id="${book.id}" class="btn btn-sm btn-outline-secondary">Edit</g:link>
                </td>
            </tr>
        </g:each>
        </tbody>
    </table>
    <g:if test="${!bookList}">
        <p class="text-muted">No books match your filters.</p>
    </g:if>
</div>

</body>
</html>


