<g:hasErrors bean="${author}">
    <div class="alert alert-danger">
        <ul class="mb-0">
            <g:eachError bean="${author}" var="error">
                <li><g:message error="${error}"/></li>
            </g:eachError>
        </ul>
    </div>
</g:hasErrors>

<div class="form-group">
    <label for="name">Name *</label>
    <g:textField name="name" value="${author?.name}" class="form-control" required="required"/>
</div>
<div class="form-group">
    <label for="email">Email</label>
    <g:field type="email" name="email" value="${author?.email}" class="form-control"/>
</div>
<div class="form-group">
    <label for="bio">Bio</label>
    <g:textArea name="bio" value="${author?.bio}" class="form-control" rows="4"/>
</div>


