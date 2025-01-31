<?php

namespace {

    use SilverStripe\CMS\Controllers\ContentController;
    use SilverStripe\Forms\CheckboxSetField;
    use SilverStripe\Forms\Form;
    use SilverStripe\Forms\FieldList;
    use SilverStripe\Forms\TextField;
    use SilverStripe\Forms\DropdownField;
    use SilverStripe\Forms\FormAction;
    use SilverStripe\Forms\LiteralField;
    use SilverStripe\ORM\ArrayLib;
    use SilverStripe\Control\HTTPRequest;
    use SilverStripe\ORM\PaginatedList;
    use SilverStripe\ORM\FieldType\DBText;
    use SilverStripe\ORM\ArrayList;
    use SilverStripe\View\ArrayData;
    use SilverStripe\Control\HTTP;
    use SilverStripe\ORM\DataList;
    use SilverStripe\ORM\DataObject;
    use SilverStripe\View\Requirements;
    use SilverStripe\Control;
    use SilverStripe\Core\Convert;
    use SilverStripe\Control\Cookie;
    use SilverStripe\Core\Environment;
    use SilverStripe\Core\Injector\Injector;
    use SilverStripe\Security\Security;
    use SilverStripe\ORM\Queries\SQLInsert;
    use SilverStripe\ORM\DataQuery;
    use Silverstripe\SiteConfig\SiteConfig;
    use SilverStripe\Control\Controller;

    class HomePageController extends PageController
    {
        private static $url_handlers = [];
        private static $allowed_actions = [];

        protected function init()
        {
            parent::init();
        }
    }
}
