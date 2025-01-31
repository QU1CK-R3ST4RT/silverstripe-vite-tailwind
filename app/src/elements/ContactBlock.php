<?php
namespace blocks;
use PageController;
use DNADesign\Elemental\Models\BaseElement;
use SilverStripe\Assets\Image;
use SilverStripe\Forms\FieldList;
use SilverStripe\AssetAdmin\Forms\UploadField;
use SilverStripe\Forms\TextField;
use SilverStripe\Forms\TextareaField;
class ContactBlock extends BaseElement
{
    private static $db = [
        'Title' => 'Varchar',
        'Content' => 'Text',
    ];
    private static $singular_name = 'Contact block';
    private static $plural_name = 'Contact blocks';
    private static $description = 'Laat een contact formulier in';
    private static $icon = 'font-icon-block-banner';
    private static $table_name = 'ContactBlock';
    private static $inline_editable = false;
    public function getCMSFields()
    {
        $fields = parent::getCMSFields();
        $fields->addFieldToTab('Root.Main', TextField::create('Title', 'Titel'), 'Content');
        $fields->addFieldToTab('Root.Main', TextareaField::create('Content', 'Content'), 'Content');
        return $fields;
    }
    public function CurrContactForm()
    {
        $Controller = PageController::curr();
        return $Controller->ContactForm();
    }
    public function getType()
    {
        return 'Contact Block';
    }
}
