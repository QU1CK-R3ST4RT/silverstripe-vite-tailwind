<?php

use SilverStripe\Forms\FieldList;
use SilverStripe\Forms\TextField;
use SilverStripe\Forms\HTMLEditor\HTMLEditorField;
use SilverStripe\ORM\DataExtension;
use SilverStripe\AssetAdmin\Forms\UploadField;
use SilverStripe\Assets\Image;
use SilverStripe\Assets\File;
use SilverStripe\Assets\Storage\AssetStore;
use SilverStripe\Forms\GridField\GridField;
use SilverStripe\Forms\GridField\GridFieldConfig_RecordEditor;
use SilverStripe\Forms\GridField\GridFieldDetailForm;
use SilverStripe\Forms\GridField\GridFieldDataColumns;
use SilverStripe\Forms\GridField\GridFieldFilterHeader;
use SilverStripe\Forms\GridField\GridFieldAddNewButton;
use SilverStripe\Forms\GridField\GridFieldDeleteAction;
use Symbiote\GridFieldExtensions\GridFieldOrderableRows;
use Symbiote\GridFieldExtensions\GridFieldAddExistingSearchButton;

class SiteConfigExtension extends DataExtension
{
    private static $db = [
	'Bedrijfsnaam' => 'Varchar(255)',
    'Iban' => 'Varchar(255)',
    'Bank' => 'Varchar(255)',
	'Grekening' => 'Varchar(255)',
    'KvkNummer' => 'Varchar(255)',
	'FaxNummer' => 'Varchar(255)',
    'BTWnummer' => 'Varchar(255)',
	'IbanG' => 'Varchar(255)',
	'BIC' => 'Varchar(255)',
    'Postcode' => 'Varchar(255)',
    'Plaats' => 'Varchar(255)',
	'Postbus' => 'Varchar(255)',
	'Adres' => 'Varchar(255)',
    'Email' => 'Varchar(255)',
    'Telefoonnummer' => 'Varchar(255)',
	'Facebook' => 'Varchar(255)',
	'Youtube' => 'Varchar(255)',
	'Linkedin' => 'Varchar(255)',
	'Instagram' => 'Varchar(255)',
	'LinksTitleRegular' => 'Varchar(255)',
	'OfferteTitle' => 'Varchar(255)',
	'OfferteContent' => 'HTMLText',
	'FormulierenEmail' => 'Varchar(255)'
	];

	private static $has_one = [
        'Logo' => Image::class,
//		'AlgemeneVoorwaarden' => Link::class,
//		'Privacyverklaring' => Link::class,
		'Uittreksel' => File::class,
//		'OfferteButton' => Link::class
	];

	private static $owns = [
        'Logo',
		'Uittreksel'
	];

	public function updateCMSFields(FieldList $fields){

        $fields->addFieldToTab("Root.Main", $Afbeelding = UploadField::create('Logo', 'Upload hier uw logo'));
			$Afbeelding->setAllowedExtensions(array('jpg', 'jpeg', 'png', 'gif', 'webp', 'svg'));

		$fields->addFieldToTab('Root.Main', TextField::create('FormulierenEmail','Formulieren Email'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Bedrijfsnaam','Bedrijfsnaam'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Telefoonnummer','Telefoonnummer'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Email','Email'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('FaxNummer','FaxNummer'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Bank','Bankrekening nummer'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Grekening','G-rekeningnummer'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Iban','Iban'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('IbanG','IBAN G-rekening'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('BIC','BIC'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('BTWnummer','BTWnummer'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('KvkNummer','KvkNummer'));
		$fields->addFieldToTab("Root.ContactGegevens", $Document = UploadField::create('Uittreksel', 'Uittreksel Kvk'));
			$Document->setAllowedExtensions(array('pdf', 'jpeg', 'png', 'gif', 'webp'));
   		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Adres','Adres'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Postcode','Postcode'));
  		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Plaats','Plaats'));
		$fields->addFieldToTab('Root.ContactGegevens', TextField::create('Postbus','Postbus'));

		$fields->addFieldToTab('Root.SocialMedia', TextField::create('Facebook','Facebook'));
		$fields->addFieldToTab('Root.SocialMedia', TextField::create('Linkedin','Linkedin'));
		$fields->addFieldToTab('Root.SocialMedia', TextField::create('Youtube','Youtube'));
		$fields->addFieldToTab('Root.SocialMedia', TextField::create('Instagram','Instagram'));

		$fields->addFieldToTab('Root.Offerte', TextField::create('OfferteTitle','Offerte titel'));
		$fields->addFieldToTab('Root.Offerte', HTMLEditorField::create('OfferteContent','Offerte content'));

		$fields->removeFieldFromTab('Root','Access');

        return $fields;
  }



	
}
