<% if $ElementalArea %>
    $ElementalArea
<% else %>
    <div class="inner typography line">
        <% include SideBar %>
        <div class="content-container unit size3of4 lastUnit">
            <article>
                <h1 class="font-bold text-5xl text-black">$Title</h1>
                <% if $ElementalArea %>
                    $ElementalArea
                <% else %>
                    <div class="content">$Content</div>
                <% end_if  %>
            </article>
        </div>
    </div>
<% end_if  %>


