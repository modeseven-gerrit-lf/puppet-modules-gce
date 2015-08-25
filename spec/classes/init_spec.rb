require 'spec_helper'

describe 'gce' do

  context 'with defaults for all parameters' do
    it { should contain_class('gce') }

    it { should contain_service('gce-hostname').with(
      { 'enable' => true }
    )}

    it { should contain_file('/usr/lib/systemd/system/gce-hostname.service') }

    it { should contain_file('/usr/local/bin/gce-fix-hostname.sh') }

    it { should contain_service('google-accounts-manager').with(
      { 'enable' => false }
    )}
  end

end
