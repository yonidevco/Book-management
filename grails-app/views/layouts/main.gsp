<!doctype html>
<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><g:layoutTitle default="Book Management"/></title>
    <asset:stylesheet src="application.css"/>
    <asset:stylesheet src="book-management.css"/>
    <g:layoutHead/>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-bm">
    <div class="container">
        <a class="navbar-brand" href="${createLink(controller: 'home', action: 'index')}">Book Management</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navMain">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMain">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><g:link class="nav-link" controller="home" action="index">Dashboard</g:link></li>
                <li class="nav-item"><g:link class="nav-link" controller="book" action="index">Books</g:link></li>
                <li class="nav-item"><g:link class="nav-link" controller="author" action="index">Authors</g:link></li>
                <li class="nav-item"><g:link class="nav-link" controller="category" action="index">Categories</g:link></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-4">
    <g:if test="${flash.message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${flash.message}
            <button type="button" class="close" data-dismiss="alert"><span>&times;</span></button>
        </div>
    </g:if>
    <g:if test="${flash.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${flash.error}
            <button type="button" class="close" data-dismiss="alert"><span>&times;</span></button>
        </div>
    </g:if>
    <g:layoutBody/>
</div>

<div class="container footer-bm text-center">
    Book Management App — Grails MVC + GORM + Services
</div>

<asset:javascript src="application.js"/>
</body>
</html>



