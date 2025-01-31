<?php

namespace {

    use SilverStripe\Forms\GridField\GridField;
    use SilverStripe\Forms\GridField\GridField_ActionMenu;
    use SilverStripe\Forms\GridField\GridFieldConfig_Base;
    use SilverStripe\Forms\GridField\GridFieldConfig_RecordEditor;
    use SilverStripe\Forms\GridField\GridFieldDetailForm_ItemRequest;
    use SilverStripe\Forms\GridField\GridFieldDeleteAction;
    use SilverStripe\Forms\GridField\GridFieldAddNewButton;
    use SilverStripe\CMS\Model\SiteTree;
    use SilverStripe\AssetAdmin\Forms\UploadField;
    use SilverStripe\Assets\Image;
    use SilverStripe\Assets\Storage\AssetStore;
    use SilverStripe\Forms\HTMLEditor\HTMLEditorField;
    use SilverStripe\Forms\TextField;
    use SilverStripe\Forms\CheckboxField;
    use SilverStripe\Forms\TextareaField;
    use SilverStripe\Forms\LiteralField;
    use SilverStripe\Forms\ListboxField;
    use DNADesign\Elemental\Models\ElementalArea;

    class HomePage extends Page
    {
        private static $db = [

        ];

        private static $has_one = [

        ];

        private static $owns = [

        ];

        private static $has_many = [

        ];

        public function getCMSFields()
        {
            $fields = parent::getCMSFields();

            //TODO: add some custom fields to this page

            return $fields;
        }
    }
}