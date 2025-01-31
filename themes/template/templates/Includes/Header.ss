<header class="bg-white w-full flex justify-center items-center relative">
    <div class="container hidden md:block">
        <div class="flex justify-around items-center">
            <div class="logo flex justify-start w-full">
                <% if $ClassName == 'HomePage' %>
                    <div class="bg-white px-6 py-1 rounded-bl-lg rounded-br-lg shadow-md logo-box !shadow-none">
                        <a href="$BaseHref" class="-m-1.5 p-1.5">
                            <span class="sr-only">$SiteConfig.Bedrijfsnaam</span>
                            <img class="h-20 w-auto" src="$SiteConfig.Logo.URL" alt="$SiteConfig.Logo.Title">
                        </a>
                    </div>
                <% else %>
                    <div class="relative">
                        <a href="$BaseHref" class="-m-1.5 p-1.5">
                            <span class="sr-only">$SiteConfig.Bedrijfsnaam</span>
                            <img class="h-20 w-auto" src="$SiteConfig.Logo.URL" alt="$SiteConfig.Logo.Title">
                        </a>
                    </div>
                <% end_if %>
            </div>
            <nav x-data="{
                navigationMenuOpen: false,
                navigationMenu: '',
                navigationMenuCloseDelay: 200,
                navigationMenuCloseTimeout: null,
                navigationMenuLeave() {
                    let that = this;
                    this.navigationMenuCloseTimeout = setTimeout(() => {
                        that.navigationMenuClose();
                    }, this.navigationMenuCloseDelay);
                },
                navigationMenuReposition(navElement) {
                    this.navigationMenuClearCloseTimeout();
                    this.\$refs.navigationDropdown.style.left = navElement.offsetLeft + 'px';
                    this.\$refs.navigationDropdown.style.marginLeft = (navElement.offsetWidth/2) + 'px';
                },
                navigationMenuClearCloseTimeout(){
                    clearTimeout(this.navigationMenuCloseTimeout);
                },
                navigationMenuClose(){
                    this.navigationMenuOpen = false;
                    this.navigationMenu = '';
                }
            }"
                 class="relative z-10 w-auto">
                <div class="relative">
                    <ul class="flex items-center justify-center flex-1 p-1 space-x-1 list-none text-primary group">
                        <% loop $Menu(1) %>
                            <li>
                                <% if $Children %>
                                    <a href="$Link" :class="{ '' : navigationMenu=='$Title', '' : navigationMenu!='$Title' }" @mouseover="navigationMenuOpen=true; navigationMenuReposition(\$el); navigationMenu='$Title'" @mouseleave="navigationMenuLeave()" class="inline-flex items-center justify-center h-10 px-4 py-2 text-lg uppercase font-medium transition-colors border-b-2 border-white hover:border-primary focus:outline-none disabled:opacity-50 disabled:pointer-events-none group w-max">
                                        <span>$MenuTitle.XML</span>
                                        <svg :class="{ '-rotate-180' : navigationMenuOpen==true && navigationMenu == '$Title' }" class="relative top-[1px] ml-1 h-3 w-3 ease-out duration-300" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="6 9 12 15 18 9"></polyline></svg>
                                    </a>
                                <% else %>
                                    <a href="$Link" class="inline-flex items-center justify-center h-10 px-4 py-2 text-lg uppercase font-medium transition-colors border-b-2 border-white hover:border-primary focus:outline-none disabled:opacity-50 disabled:pointer-events-none bg-background group w-max">
                                        $MenuTitle.XML
                                    </a>
                                <% end_if %>
                            </li>
                        <% end_loop %>
                    </ul>
                </div>
                <div x-ref="navigationDropdown" x-show="navigationMenuOpen"
                     x-transition:enter="transition ease-out duration-100"
                     x-transition:enter-start="opacity-0 scale-90"
                     x-transition:enter-end="opacity-100 scale-100"
                     x-transition:leave="transition ease-in duration-100"
                     x-transition:leave-start="opacity-100 scale-100"
                     x-transition:leave-end="opacity-0 scale-90"
                     @mouseover="navigationMenuClearCloseTimeout()" @mouseleave="navigationMenuLeave()"
                     class="absolute top-0 pt-3 duration-200 ease-out -translate-x-1/2 translate-y-11" x-cloak>

                    <div class="flex justify-center w-auto h-auto overflow-hidden bg-white border rounded-md shadow-sm border-neutral-200/70">
                        <% loop $Menu(1) %>
                            <% if $Children %>
                                <div x-show="navigationMenu == '$Title'" class="flex items-stretch justify-center w-full max-w-2xl p-6 gap-x-3">
                                    <div class="w-full">
                                        <% loop $Children %>
                                            <a href="$Link" @click="navigationMenuClose()" class="block px-3.5 py-3 text-base border-b-2 border-white hover:border-primary mb-1">
                                                <span class="block mb-1 font-medium text-primary uppercase ">$MenuTitle.XML</span>
                                            </a>
                                        <% end_loop %>
                                    </div>
                                </div>
                            <% end_if %>
                        <% end_loop %>
                    </div>
                </div>
            </nav>
        </div>
    </div>
    <div class="container flex md:hidden">
        <div class="flex md:hidden w-full items-center justify-between px-4 md:px-0">
            <div class="flex lg:flex-1 relative min-h-[104px]">
                <% if $ClassName == 'HomePage' %>
                    <div class="bg-white px-6 py-1 rounded-bl-lg rounded-br-lg shadow-md logo-box !shadow-none">
                        <a href="$BaseHref" class="-m-1.5 p-1.5">
                            <span class="sr-only">$SiteConfig.Bedrijfsnaam</span>
                            <img class="h-14 w-auto" src="$SiteConfig.Logo.URL" alt="$SiteConfig.Logo.Title">
                        </a>
                    </div>
                <% else %>
                    <div class="relative">
                        <a href="$BaseHref" class="-m-1.5 p-1.5">
                            <span class="sr-only">$SiteConfig.Bedrijfsnaam</span>
                            <img class="h-14 w-auto" src="$SiteConfig.Logo.URL" alt="$SiteConfig.Logo.Title">
                        </a>
                    </div>
                <% end_if %>
            </div>
            <div class="flex lg:hidden float-right">
                <button id="Summon-Menu" type="button"
                        class="-m-2.5 inline-flex items-center justify-center rounded-md p-2.5 text-gray-700">
                    <span class="sr-only">Open main menu</span>
                    <svg class="h-8 w-8" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor"
                         aria-hidden="true">
                        <path stroke-linecap="round" stroke-linejoin="round"
                              d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5"/>
                    </svg>
                </button>
            </div>
        </div>

        <div class="lg:hidden" role="dialog" aria-modal="true">
            <div id="mob-tablet-menu" class="fixed inset-y-0 right-0 z-10 w-2/3 overflow-y-auto bg-primary px-6 py-6 sm:max-w-sm sm:ring-1 sm:ring-gray-900/10" style="right:-1000px;">
                <div class="flex items-center justify-end">
                    <button id="DismisTablet-Mobile-menu" type="button" class="-m-2.5 rounded-md p-2.5 text-white">
                        <span class="sr-only">Close menu</span>
                        <svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" aria-hidden="true">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/>
                        </svg>
                    </button>
                </div>
                <div class="mt-6 flow-root">
                    <div class="-my-6 divide-y divide-gray-500/10">
                        <div class="space-y-2 py-6">
                            <div class="">
                                <script>
                                    function ToggleClass(e) {
                                        let Dropdowns = document.getElementsByClassName('dropdown');
                                        let element = document.getElementById(e.getAttribute('datasrc'));

                                        for (const f of Dropdowns) {
                                            if (f.id === element.id ) {
                                                if (!element.classList.contains('active')) {
                                                    element.classList.remove('not-active');
                                                    element.classList.add('active');
                                                } else {
                                                    element.classList.remove('active');
                                                    element.classList.add('not-active');
                                                }
                                            } else {
                                                f.classList.remove('active')
                                            }
                                        }


                                    }
                                </script>
                                <% loop $Menu(1) %>

                                    <%-- Multi Level --%>
                                    <% if Children %>
                                        <button onclick="ToggleClass(this)" datasrc="$MenuTitle.XML-submenu-mobile" type="button" class="flex w-full items-center justify-between rounded-lg py-2 pl-3 pr-3.5 text-base font-semibold leading-7 text-white" aria-controls="disclosure-1" aria-expanded="false">
                                            $MenuTitle.XML
                                            <svg class="h-5 w-5 flex-none" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                                                <path fill-rule="evenodd" d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z" clip-rule="evenodd"/>
                                            </svg>
                                        </button>

                                        <div id="$MenuTitle.XML-submenu-mobile" class="hidden dropdown mt-2 space-y-2" id="disclosure-1">
                                            <a href="$link" class="rounded-lg py-2 pl-6 pr-3 text-sm md:text-lg  font-semibold leading-7 text-white flex items-center">

                                                <%-- menu icon --%>
                                                <% if $Icon %>
                                                    <div class="flex h-11 w-11 flex-none items-center justify-center rounded-lg bg-gray-50 group-hover:bg-white mr-2">
                                                        $Icon.RAW
                                                    </div>
                                                <% end_if %>
                                                <div CLASS="font-bold">
                                                    $MenuTitle.XML
                                                </div>
                                            </a>
                                            <%-- begin submenu list mobile --%>
                                            <% loop $Children %>
                                                <a href="$link" class="rounded-lg py-2 pl-6 pr-3 text-sm md:text-lg  font-semibold leading-7 text-white flex items-center">

                                                    <%-- menu icon --%>
                                                    <% if $Icon %>
                                                        <div class="flex h-11 w-11 flex-none items-center justify-center rounded-lg bg-gray-50 group-hover:bg-white mr-2">
                                                            $Icon.RAW
                                                        </div>
                                                    <% end_if %>
                                                    $MenuTitle.XML
                                                </a>
                                            <% end_loop %>
                                            <%-- end submenu list mobile --%>
                                        </div>
                                        <%-- End Multi Level --%>

                                        <%-- Single Level --%>
                                    <% else %>
                                        <a href="$link" class=" block rounded-lg px-3 py-2 text-base font-semibold leading-7 text-white">$MenuTitle.XML</a>
                                    <% end_if %>
                                    <%-- End Single Level --%>

                                <% end_loop %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>
