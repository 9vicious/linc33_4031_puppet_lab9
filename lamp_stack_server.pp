# lamp_stack_server.pp
# This manifest installs a full LAMP stack on Ubuntu

# -------------------------
# 1. Install Apache2
# -------------------------
package { 'apache2':
  ensure => installed,
}

# -------------------------
# 2. Install PHP
# -------------------------
package { 'php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['apache2'],
}

package { 'libapache2-mod-php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}

package { 'php-cli':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}

package { 'php-mysql':
  ensure  => installed,
  notify  => Service['apache2'],
  require => Package['php'],
}

# -------------------------
# 3. Apache2 Service
# -------------------------
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [Package['apache2'], Package['php']],
}

# -------------------------
# 4. PHP Info Page
# -------------------------
file { '/var/www/html/phpinfo.php':
  source  => '/home/linc33/linc33_inet4031_puppet_lab9/phpinfo.php',
  notify  => Service['apache2'],
  require => Package['apache2'],
}

# -------------------------
# 5. Install MariaDB
# -------------------------
package { 'mariadb-server':
  ensure => installed,
}

service { 'mariadb':
  ensure  => running,
  enable  => true,
  require => Package['mariadb-server'],
}
