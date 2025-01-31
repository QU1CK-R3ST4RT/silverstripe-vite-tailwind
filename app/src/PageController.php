<?php

namespace {

    use SilverStripe\CMS\Controllers\ContentController;
    use SilverStripe\Control\Email\Email;
    use SilverStripe\Forms\EmailField;
    use SilverStripe\Forms\FieldList;
    use SilverStripe\Forms\Form;
    use SilverStripe\Forms\FormAction;
    use SilverStripe\Forms\RequiredFields;
    use SilverStripe\Forms\TextareaField;
    use SilverStripe\Forms\TextField;

    class PageController extends ContentController
    {
        private static $allowed_actions = [
            'ContactForm',
        ];

        protected function init()
        {
            parent::init();
            // You can include any CSS or JS required by your project here.
            // See: https://docs.silverstripe.org/en/developer_guides/templates/requirements/
        }

        public function ContactForm()
        {
            $fields = new FieldList(
                new TextField('Name', 'Naam'),
                new TextField('Subject','Onderwerp'),
                new EmailField('Email'),
                new TextareaField('Message', 'Bericht')
            );
            $actions = new FieldList(
                new FormAction('submit', 'Verstuur')
            );
            $validator = new RequiredFields('Name', 'Message','Email','Subject');

            return new Form($this, 'ContactForm', $fields, $actions, $validator);
        }

        public function submit($data, $form)
        {
            $email = new Email();

            $email->setTo('dion@dima.nl');
            $email->setFrom($data['Email']);
            $email->setSubject("Contact Bericht van {$data["Name"]}");

            $messageBody = " 
                <h3><b>Onderwerp:</b> {$data['Subject']}</h3> 
                <p><b>Naam:</b> {$data['Name']}</p> 
                <p><b>Email:</b> {$data['Email']}</p> 
                <p><b>Bericht:</b> {$data['Message']}</p> 
            ";
            $email->setBody($messageBody);
            $email->send();
            return [
                'Content' => '<p>Dank je voor je bericht !</p>',
                'Form' => ''
            ];
        }
    }
}
