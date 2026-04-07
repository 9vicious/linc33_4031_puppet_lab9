<?php
phpinfo();
?>
file { '/var/www/html/phpinfo.php':
  source  => '/home/linc33/jea_inet4031_puppet_lab9/phpinfo.php',
  notify  => Service['apache2'],
  require => Package['apache2'],
}
# Install MariaDB server
package { 'mariadb-server':
  ensure => installed,
}

# Start MariaDB service
service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}
