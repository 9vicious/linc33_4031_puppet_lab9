# Ensure groups exist (only once each)
group { ['group01','group02']:
  ensure => present,
}

# Create user04
user { 'user04':
  ensure     => present,
  shell      => '/bin/bash',
  password   => '$6$xyz$RS.wHeM.mhNC0lxrp5Zds0ubSAKobEjpYvIWroBijzmu0tuqfQ1C6iBejYnxrEonuCOM0jgFUF3Dc038gW2.D.', # hashed password
  groups     => 'group01',
  managehome => true,
}

# Create user06 (no password for simplicity)
user { 'user06':
  ensure     => present,
  shell      => '/bin/bash',
  groups     => ['group01','group02'],
  managehome => true,
}
