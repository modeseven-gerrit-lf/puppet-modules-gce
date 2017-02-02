# Class: gce
# ===========================
#
# Full description of class gce here.
#
# Parameters
# ----------
#
# Document parameters here.
#
# * `sample parameter`
# Explanation of what this parameter affects and what it defaults to.
# e.g. "Specify one or more upstream ntp servers as an array."
#
# Variables
# ----------
#
# Here you should define a list of variables that this module would require.
#
# * `sample variable`
#  Explanation of how this variable affects the function of this class and if
#  it has a default. e.g. "The parameter enc_ntp_servers must be set by the
#  External Node Classifier as a comma separated list of hostnames." (Note,
#  global variables should be avoided in favor of class parameters as
#  of Puppet 2.6.)
#
# Examples
# --------
#
# @example
#    class { 'gce':
#      servers => [ 'pool.ntp.org', 'ntp.local.company.com' ],
#    }
#
# Authors
# -------
#
# Author Name <author@domain.com>
#
# Copyright
# ---------
#
# Copyright 2015 Your name here, unless otherwise noted.
#
class gce {

  service { 'gce-hostname':
    ensure    => running,
    enable    => true,
    name      => 'gce-hostname.service',
    hasstatus => false,
    require   => [
      File['/usr/local/bin/gce-fix-hostname.sh'],
      File['/usr/lib/systemd/system/gce-hostname.service']
    ]
  }

  file { '/usr/local/bin/gce-fix-hostname.sh':
    owner    => 'root',
    group    => 'root',
    mode     => '0755',
    source   => [
      'puppet:///modules/gce/gce-fix-hostname.sh',
    ],
    checksum => 'sha256'
  }

  file { '/usr/lib/systemd/system/gce-hostname.service':
    owner    => 'root',
    group    => 'root',
    mode     => '0644',
    source   => [
      'puppet:///modules/gce/gce-hostname.service',
    ],
    checksum => 'sha256'
  }

  # Disable the addition of password-less sudo for gce accounts
  service { 'google-accounts-manager':
    ensure => stopped,
    enable => false,
    name   => 'google-accounts-manager.service'
  }

  file_line { 'eth0-peerdns':
    ensure => present,
    line   => 'PEERDNS=no',
    path   => '/etc/sysconfig/network-scripts/ifcfg-eth0',
    match  => '^PEERDNS',
  }

  file_line { 'eth0-peerntp':
    ensure => present,
    line   => 'PEERNTP=no',
    path   => '/etc/sysconfig/network-scripts/ifcfg-eth0',
    match  => '^PEERNTP',
  }

  file_line { 'NM-no-ntp-server':
    ensure => absent,
    line   => 'also request ntp-servers;',
    path   => '/var/lib/NetworkManager/dhclient-eth0.conf',
  }
}
