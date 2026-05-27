<g:hasErrors bean="${book}">
    <div class="alert alert-danger">
        <ul class="mb-0">
            <g:eachError bean="${book}" var="error">
                <li><g:message error="${error}"/></li>
            </g:eachError>
        </ul>
    </div>
</g:hasErrors>

<div class="form-row">
    <div class="form-group col-md-8">
        <label for="title">Title *</label>
        <g:textField name="title" value="${book?.title}" class="form-control" required="required"/>
    </div>
    <div class="form-group col-md-4">
        <label for="isbn">ISBN *</label>
        <g:textField name="isbn" value="${book?.isbn}" class="form-control" required="required"/>
    </div>
</div>

<div class="form-row">
    <div class="form-group col-md-4">
        <label for="author.id">Author *</label>
        <g:select name="author.id" from="${authorList}" optionKey="id" optionValue="name"
                  value="${book?.author?.id}" class="form-control" noSelection="['': '-- Select --']"/>
    </div>
    <div class="form-group col-md-4">
        <label for="category.id">Category *</label>
        <g:select name="category.id" from="${categoryList}" optionKey="id" optionValue="name"
                  value="${book?.category?.id}" class="form-control" noSelection="['': '-- Select --']"/>
    </div>
    <div class="form-group col-md-4">
        <label for="status">Status</label>
        <g:select name="status" from="${statusList}" value="${book?.status}" class="form-control"/>
    </div>
</div>

<div class="form-row">
    <div class="form-group col-md-3">
        <label for="price">Price *</label>
        <g:field type="number" name="price" value="${book?.price}" class="form-control" step="0.01" min="0"/>
    </div>
    <div class="form-group col-md-3">
        <label for="pages">Pages</label>
        <g:field type="number" name="pages" value="${book?.pages}" class="form-control" min="1"/>
    </div>
    <div class="form-group col-md-3">
        <label for="publishedDate">Published</label>
        <g:field type="date" name="publishedDate" value="${book?.publishedDate}" class="form-control"/>
    </div>
</div>

<div class="form-group">
    <label for="description">Description</label>
    <g:textArea name="description" value="${book?.description}" class="form-control" rows="4"/>
</div>


