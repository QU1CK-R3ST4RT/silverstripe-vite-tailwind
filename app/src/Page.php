<?php

namespace {

    use SilverStripe\AssetAdmin\Forms\UploadField;
    use SilverStripe\CMS\Model\SiteTree;
    use SilverStripe\Forms\HTMLEditor\HTMLEditorField;
    use SilverStripe\Forms\LiteralField;
    use SilverStripe\Forms\Tab;
    use SilverStripe\Forms\TextareaField;
    use SilverStripe\Forms\TextField;
    use SilverStripe\Forms\ToggleCompositeField;
    use SilverStripe\Forms\TabSet;

    class Page extends SiteTree
    {
        private static $db = [
            'ShortDescription' => 'HTMLText',
            'Icon' => 'HTMLText',
            'CannonicalURL' => 'Varchar(255)',
            'Text1' => 'Varchar(255)',
            'Text2' => 'Varchar(255)',
        ];

        private static $has_one = [];

        public function getCMSFields()
        {
            $fields = parent::getCMSFields();

            // Access the ToggleCompositeField by name
            $metadataToggle = $fields->fieldByName('Root.Main.Metadata');

            // Ensure ToggleCompositeField is a ToggleCompositeField
            if ($metadataToggle instanceof ToggleCompositeField) {
                // Access the actual content field
                $metadataContent = $metadataToggle->FieldList();

                // Add the TextField to the ToggleCompositeField
                $metadataContent->push(
                    TextField::create('CannonicalURL', 'Canonical URL')
                        ->setDescription('Een canonieke URL is de voorkeurs-URL voor een webpagina.')
                );
            }

            /* --------- <accordion-field> --------- */
            $toggleCompositeField = ToggleCompositeField::create(
                'MenuSettings',
                'Menu Settings',
                [
                    TextareaField::create('Icon', 'Icon'),
                    HTMLEditorField::create('ShortDescription','Short Description')
                ]
            );

            $fields->addFieldToTab('Root.Main', $toggleCompositeField);

            /* --------- <Spacer-field> --------- */
            $fields->addFieldToTab('Root.Main', LiteralField::create('Spacer','<div class="mt-5"></div>'),'Metadata');
            /* --------- </Spacer-field> --------- */


            /* --------- <TabSet-field> --------- */
            $myTabSet = TabSet::create('Extra Tabs ',
                $tab1 = Tab::create('General',
                    UploadField::create('Banner', 'Banner Image')
                ),
                $tab2 = Tab::create('Advanced',
                    TextField::create('Text2', 'My Text Field 2')
                )
            );

            $fields->addFieldToTab('Root', $myTabSet, 'Metadata');
            /* --------- </TabSet-field> --------- */

            /* --------- <Spacer-field> --------- */
            $fields->addFieldToTab('Root.Main', LiteralField::create('Spacer','<div class="mt-5"></div>'),'Metadata');
            /* --------- </Spacer-field> --------- */

            return $fields;
        }
    }
}
