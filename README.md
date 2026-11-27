# Samostatná práce: Instalace Zabbixu 8.0 LTS na CentOS Stream

![Titulní ilustrace s logy Zabbix, Vagrant a CentOS Stream nad virtuálním serverem](Images/zabbix8.png)

## Postup

Připravte reprodukovatelnou instalaci **Zabbix serveru 8.0 LTS** ve virtuálním stroji **CentOS Stream**. Virtuální stroj vytvořte pomocí **Vagrantu** a instalaci proveďte **shell skriptem** spuštěným jako Vagrant provisioning. Pro databázi použijte **MariaDB**. Na stejný stroj nainstalujte také Zabbix Agent 2 a zpřístupněte webové rozhraní.

## 1. Virtuální stroj a automatizace

- Vytvořen `Vagrantfile` pro CentOS Stream 9 (například box `bento/centos-stream-9`) a VirtualBox. Nastaveno 2 CPU a 4 GB RAM
- Nastaveno hostname `zabbix-server` a přesměrování HTTP portu na `127.0.0.1` hostitelského počítače. SSH zpřístupněte přes `vagrant ssh`; případné vlastní přesměrování SSH omezte také na `127.0.0.1`.
- Připojeny shell skripty pomocí `config.vm.provision "shell"`
- Přenesen soubor pomocí `config.vm.provision "file"`

## 2. Instalace Zabbixu

Ve skriptu proveďte tyto kroky:

1. Přidejte **oficiální repozitář Zabbix 8.0 pro CentOS Stream 9** a nainstalujte balíčky pro Zabbix server s databází MySQL/MariaDB, webové rozhraní, Apache, SQL schéma a Zabbix Agent 2. Nepoužívejte balíčky Zabbixu z výchozího repozitáře CentOS.
2. Nainstalujte MariaDB, vytvořte databázi `zabbix` s kódováním `utf8mb4` a uživatele s přístupem pouze k této databázi. Počáteční schéma a data importujte právě jednou.
3. Nastavte připojení Zabbix serveru a webového rozhraní k databázi. Hesla nesmějí být zveřejněna v README, snímcích obrazovky ani v historii Git. Popište, jak se při spuštění předávají nebo vytvářejí.
4. Spusťte a povolte služby MariaDB, Zabbix server, Zabbix Agent 2 a Apache. Agenta nastavte tak, aby monitoroval místní server.
5. Dokončete prvotní nastavení webového rozhraní. V jeho záhlaví nastavte vlastní rozpoznatelný název serveru, například své jméno nebo školní identifikátor. Instalujte do systému `zabbix.conf.php` a nakonfigurujte ho tak aby nebylo nutné ručně procházet PHP wizard.

## 3. Ověření monitorování

- Otevřete webové rozhraní z hostitelského počítače. Uveďte přesnou adresu a port ve svém README.
- Přidejte místní CentOS Stream 9 jako hosta a přiřaďte vhodnou šablonu pro Zabbix Agent 2. V **Latest data** ukažte aktuální hodnoty z agenta.
- Importujte hosta `sposdk.cz` z některého souboru v adresáři [`Zabbix/export`](Zabbix/export/) a ověřte v **Latest data** hodnoty pro TLS/SSL certifikát `https://sposdk.cz`. Pokud import staršího exportu vyžaduje úpravu pro Zabbix 8.0, změnu popište a upravený export odevzdejte.
- Ověřte běh služeb příkazem `systemctl status` nebo `systemctl is-active`.

## 4. Odevzdáno

