<div class="element-form element-base flex items-center justify-center flex-col py-[50px]">
    <% if $Title && $ShowTitle %>
        <div class="container w-full flex flex-col text-left py-6">
            <h4 class="md:text-xl lg:text-4xl font-bold font-head mb-6">$Title</h4>
        </div>
    <% end_if %>
    <div class="container w-full flex flex-col text-center items-center py-6">
        <div class="grid grid-cols-1 md:grid-cols-1 lg:grid-cols-12 w-full">
            <div class="col-span-1 md:col-span-1 lg:col-span-5 px-3 md:px-3">
                <div class="shadow-md w-full py-4 px-2 bg-white mb-2">
                    <div class="grid grid-cols-5">
                        <div class="col-span-5 flex items-center text-left">
                            <div class="icon text-white bg-[#333] w-14 h-14 rounded-full flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" class="text-white w-8"><path fill="currentColor" d="M6.62 10.79c1.44 2.83 3.76 5.14 6.59 6.59l2.2-2.2c.27-.27.67-.36 1.02-.24c1.12.37 2.33.57 3.57.57c.55 0 1 .45 1 1V20c0 .55-.45 1-1 1c-9.39 0-17-7.61-17-17c0-.55.45-1 1-1h3.5c.55 0 1 .45 1 1c0 1.25.2 2.45.57 3.57c.11.35.03.74-.25 1.02z"/></svg>
                            </div>
                            <div class="text flex flex-col ml-6">
                                <p class="font-bold text-lg md:text-2xl lg:text-3xl">Telefoonnummer</p>
                                <p class="font-normal text-base md:text-xl"><% with $SiteConfig %>$Telefoonnummer<% end_with %></p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="shadow-md w-full py-4 px-2 bg-white mb-2">
                    <div class="grid grid-cols-5">
                        <div class="col-span-5 flex items-center text-left">
                            <div class="icon text-white bg-[#333] w-14 h-14 rounded-full flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" class="text-white w-8"><path fill="currentColor" d="M22 6c0-1.1-.9-2-2-2H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2zm-2 0l-8 5l-8-5zm0 12H4V8l8 5l8-5z"/></svg>
                            </div>
                            <div class="text flex flex-col ml-6">
                                <p class="font-bold text-lg md:text-2xl lg:text-3xl">Email</p>
                                <p class="font-normal text-base md:text-xl"><% with $SiteConfig %>$Email<% end_with %></p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="shadow-md w-full py-4 px-2 bg-white mb-2">
                    <div class="grid grid-cols-5">
                        <div class="col-span-5 flex items-center text-left">
                            <div class="icon text-white bg-[#333] w-14 h-14 rounded-full flex items-center justify-center">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" class="text-white w-8"><path fill="currentColor" d="M12 11.5A2.5 2.5 0 0 1 9.5 9A2.5 2.5 0 0 1 12 6.5A2.5 2.5 0 0 1 14.5 9a2.5 2.5 0 0 1-2.5 2.5M12 2a7 7 0 0 0-7 7c0 5.25 7 13 7 13s7-7.75 7-13a7 7 0 0 0-7-7"/></svg>
                            </div>
                            <div class="text flex flex-col ml-6">
                                <p class="font-bold text-lg md:text-2xl lg:text-3xl">Adres</p>
                                <p class="font-normal text-base md:text-xl"><% with $SiteConfig %>$Adres, $Postcode $Plaats<% end_with %></p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="shadow-md w-full bg-white">
                    <div class="grid grid-cols-5">
                        <div class="col-span-5 flex items-center text-left">
                            <iframe class="w-full h-full min-h-[200px] md:min-h-[300px]" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2457.0868809906965!2d6.113369576901822!3d51.98707007554886!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x47c798f9b1260fb1%3A0x8c8c50c51f2af75d!2sSmeltink%20Bouw-%20en%20Aannemingsbedrijf%20B.V.!5e0!3m2!1snl!2snl!4v1718263758966!5m2!1snl!2snl" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-span-1 md:col-span-1 lg:col-span-7 w-full form-custom px-3 md:px-3 h-full">
                <div class="shadow-md w-full py-6 px-8 text-left h-full">
                    $Form
                </div>
            </div>
        </div>
    </div>
</div>
