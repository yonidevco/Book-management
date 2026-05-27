<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Dashboard</title>
</head>
<body>

<div class="page-header d-flex justify-content-between align-items-center">
    <h1>Dashboard</h1>
    <g:link controller="book" action="create" class="btn btn-bm-primary">+ Add Book</g:link>
</div>

<div class="row mb-4">
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="value">${stats.bookCount}</div>
            <div class="label">Books</div>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="value">${stats.authorCount}</div>
            <div class="label">Authors</div>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="value">${stats.categoryCount}</div>
            <div class="label">Categories</div>
        </div>
    </div>
    <div class="col-md-3 col-6 mb-3">
        <div class="stat-card">
            <div class="value">${stats.available}</div>
            <div class="label">Available</div>
        </div>
    </div>
</div>

<div class="content-card">
    <h5 class="mb-3">Recently added books</h5>
    <g:if test="${recentBooks}">
        <table class="table table-bm table-hover">
            <thead>
            <tr>
                <th>Title</th>
                <th>Author</th>
                <th>Category</th>
                <th>Status</th>
                <th></th>
            </tr>
            </thead>
            <tbody>
            <g:each in="${recentBooks}" var="book">
                <tr>
                    <td>${book.title}</td>
                    <td>${book.author?.name}</td>
                    <td>${book.category?.name}</td>
                    <td><g:render template="/book/statusBadge" model="[status: book.status]"/></td>
                    <td class="text-right"><g:link controller="book" action="show" id="${book.id}">View</g:link></td>
                </tr>
            </g:each>
            </tbody>
        </table>
    </g:if>
    <g:else>
        <p class="text-muted mb-0">No books yet. <g:link controller="book" action="create">Create the first book</g:link>.</p>
    </g:else>
</div>

<p class="text-muted mt-3 small">
    Architecture: <strong>Controllers (MVC)</strong> &rarr; <strong>Services</strong> &rarr; <strong>GORM domains</strong>
</p>
</body>
</html>



