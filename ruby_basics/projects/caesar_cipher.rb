def caeser_cipher(message, key) 
  result = ""

  message.each_char do |char| 
    if char >= 'a' && char <= 'z'
      result += ((char.ord - 'a'.ord + key) % 26 + 'a'.ord).chr
    elsif char >= 'A' && char <= 'Z'
      result += ((char.ord - 'A'.ord + key) % 26 + 'A'.ord).chr 
    else
      result += char
    end         
  end

  puts result
end

caeser_cipher("Hello World", 3)