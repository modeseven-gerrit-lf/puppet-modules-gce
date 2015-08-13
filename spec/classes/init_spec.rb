require 'spec_helper'
describe 'gce' do

  context 'with defaults for all parameters' do
    it { should contain_class('gce') }
  end
end
