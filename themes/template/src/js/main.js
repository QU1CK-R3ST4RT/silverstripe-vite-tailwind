// Import our custom CSS
import '../scss/style.scss'
import 'jquery';

import GLightbox from 'glightbox';
import 'glightbox/dist/css/glightbox.min.css';

// import Swiper
import Swiper from 'swiper/bundle';
import 'swiper/css/bundle';

import Alpine from 'alpinejs'
import collapse from '@alpinejs/collapse'
Alpine.plugin(collapse)

window.Alpine = Alpine

Alpine.start()

$('#mobSubmenuButton').on('click', function (e) {
    let element = $('#MobileSubmenu');

    if (!element.hasClass('active')){
        // element.slideDown();
        element.removeClass('not-active');
        element.addClass('active');
    } else {
        // element.slideUp();
        element.removeClass('active');
        element.addClass('not-active');
    }
})
$('#DismisTablet-Mobile-menu').on('click', function (e) {
    let element = $('#mob-tablet-menu');
    element.animate({"right":"-1000px"}, "slow").removeClass('active');
})
$('#Summon-Menu').on('click', function (e) {
    let element = $('#mob-tablet-menu');
    element.animate({"right":"0px"}, "slow").addClass('active');
})
