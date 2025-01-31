<?php
namespace {

    use Models\DataObjectExample;
    use SilverStripe\Admin\ModelAdmin;
    class PortfolioItems extends ModelAdmin
    {
        private static $managed_models = [
            DataObjectExample::class
        ];
        private static $url_segment = 'DataObjectExamples';
        private static $menu_title = 'Example';
    }
}