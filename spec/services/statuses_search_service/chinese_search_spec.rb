# frozen_string_literal: true

require 'rails_helper'

RSpec.describe StatusesSearchService, :search do
  it 'matches simplified and traditional terms without matching scattered characters' do
    skip '需要启用 ES_CHINESE_SEARCH 并安装中文搜索插件' unless ChineseSearch.enabled?

    status = Fabricate(:status, text: '北京大學的軟件')
    account = status.account
    Fabricate(:status, account: account, text: '大学位于北京')

    expect(subject.call('软件', account, limit: 5)).to contain_exactly(status)
    expect(subject.call('北京大学', account, limit: 5)).to contain_exactly(status)
    expect(subject.call('"北京大學"', account, limit: 5)).to contain_exactly(status)
  end
end
