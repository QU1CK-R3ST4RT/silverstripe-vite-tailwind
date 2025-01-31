![](dima.png)
## Overview

Base project folder for a Silverstripe Tailwind-vite project. <br>
Includes: Silverstripe, SCSS, Vite, TailwindCSS, AlpineJS, SwiperJS, Symfony vardumper, Elemental, Userforms, Homestead

<br>

## Requirements 📦

- [**Xampp (PHP 8.1)**](https://sourceforge.net/projects/xampp/files/XAMPP%20Windows/8.1.25/xampp-windows-x64-8.1.25-0-VS16-installer.exe)
- [**Composer (Windows)**](https://getcomposer.org/Composer-Setup.exe)
- [**Vagrant**](https://developer.hashicorp.com/vagrant/install?product_intent=vagrant)
- [**Nodejs**](https://nodejs.org/dist/v22.13.1/node-v22.13.1-x64.msi)
- [**Virtual Box**](https://www.oracle.com/virtualization/technologies/vm/downloads/virtualbox-downloads.html)
- CLI Experience

<br>

## Installation 📩
### 1. **Open virtual box**

<br>

### 2. **Run in CLI**
project_root/
```sh
composer i
```

project_root/
```sh
php vendor/bin/homestead make
```

project_root/
```sh
vagrant up
```

project_root/
```sh
vagrant ssh
```
password: vagrant

<br>

homestead@vagrant
```sh
~$ cd code
```

homestead@vagrant /code
```sh
~$ install
```
<br>

be sure that `homestead.test` is mapped to `192.168.56.56` in your hosts file.
Or any other host that is configured in `Homestead.yml`: never push your configuration to git though.


<br>


## Development 🚀

### **To start development be sure to run this command from windows**

project_root/themes/template
```sh
npm run watch
```

<br>

## Adding a package 📦

### Composer
project_root
```sh
composer require {name}
```

<br>

### Npm
project_root/themes/template
```sh
npm install {name}
```
**Scripts and styles are both imported in 'project_root/themes/template/src/js/main.js'**
this is because Vite will pick this up and replace the import statement with the corresponding files.

project_root/themes/template/src/js/main.js
```javascript
// import Swiper JS
import Swiper from 'swiper';

// import Swiper styles
import 'swiper/css';
```

<br>

## Deploy to live 🎥

### Robots
be sure to empty the file contents on live environment

<br>

### Admin login
create a strong password [**here**](https://sterkwachtwoord.nl/)

<br>
