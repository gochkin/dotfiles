function ll --wraps=eza --description 'alias ll=eza --long --classify=always --smart-group --header'
  eza --long --classify=always --smart-group --header $argv
end
