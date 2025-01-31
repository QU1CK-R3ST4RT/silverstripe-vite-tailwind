<?php

namespace blocks;

use DNADesign\Elemental\Models\BaseElement;
use SilverStripe\Assets\Image;
use SilverStripe\AssetAdmin\Forms\UploadField;
use SilverStripe\Forms\TextField;
use SilverStripe\Forms\NumericField;
use TractorCow\Colorpicker\Color;
use TractorCow\Colorpicker\Forms\ColorField;

class SimpleBanner extends BaseElement
{
    private static $db = [
        'Title' => 'Text',
        'SubTitle' => 'Text',
        'AccentColor' => Color::class,
        'TxtColor' => Color::class,
        'Height' => 'Text',
        'Font' => 'Text'
    ];

    private static $singular_name = 'SimpleBanner';
    private static $plural_name = 'SimpleBanners';
    private static $icon = 'font-icon-block-banner';
    private static $table_name = 'SimpleBanner';
    private static $inline_editable = false;

    private static $has_one = [
        "Image" =>  Image::class,
    ];

    private static $owns = [
        "Image"
    ];

    public function getCMSFields()
    {
        $fields = parent::getCMSFields();

        $fields->addFieldToTab("Root.Main", UploadField::create('Image', 'Image'));
        $fields->addFieldToTab("Root.Main", TextField::create('Title', 'Title'));
        $fields->addFieldToTab("Root.Main", TextField::create('SubTitle', 'SubTitle'));
        $fields->addFieldToTab("Root.Theme", ColorField::create('AccentColor', 'Accent Color'));
        $fields->addFieldToTab("Root.Theme", TextField::create('Height', 'Height In Vh'));
        $fields->addFieldToTab("Root.Theme", ColorField::create('TxtColor', 'Text Color'));
        $fields->addFieldToTab("Root.Theme", TextField::create('Font', 'Font'));

        return $fields;
    }

    public function getType()
    {
        return 'Banner';
    }
}
