<g:hasErrors bean="${category}">
    <div class="alert alert-danger">
        <ul class="mb-0">
            <g:eachError bean="${category}" var="error">
                <li><g:message error="${error}"/></li>
            </g:eachError>
        </ul>
    </div>
</g:hasErrors>

<div class="form-group">
    <label for="name">Name *</label>
    <g:textField name="name" value="${category?.name}" class="form-control" required="required"/>
</div>
<div class="form-group">
    <label for="description">Description</label>
    <g:textArea name="description" value="${category?.description}" class="form-control" rows="3"/>
</div>


