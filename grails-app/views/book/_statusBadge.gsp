<%
    def css = 'badge-available'
    if (status?.name() == 'BORROWED') css = 'badge-borrowed'
    else if (status?.name() == 'RESERVED') css = 'badge-reserved'
    else if (status?.name() == 'ARCHIVED') css = 'badge-archived'
%>
<span class="badge badge-pill ${css}">${status?.label}</span>


