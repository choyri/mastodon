# frozen_string_literal: true

module ChineseSearch
  def self.enabled?
    ENV['ES_CHINESE_SEARCH'] == 'true'
  end

  def self.analysis
    return {} unless enabled?

    {
      char_filter: { t2s: { type: 'stconvert', convert_type: 't2s', keep_both: false } },
      analyzer: {
        zh_index: { char_filter: ['t2s'], tokenizer: 'ik_max_word' },
        zh_search: { char_filter: ['t2s'], tokenizer: 'ik_smart' },
      },
    }
  end
end
