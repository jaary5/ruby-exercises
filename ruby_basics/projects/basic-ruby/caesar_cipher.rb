def caeser_cipher(message, key)
  result = ''

  message.each_char do |char|
    result += if char >= 'a' && char <= 'z'
                ((char.ord - 'a'.ord + key) % 26 + 'a'.ord).chr
              elsif char >= 'A' && char <= 'Z'
                ((char.ord - 'A'.ord + key) % 26 + 'A'.ord).chr
              else
                char
              end
  end

  puts result
end

caeser_cipher('Hello World', 3)