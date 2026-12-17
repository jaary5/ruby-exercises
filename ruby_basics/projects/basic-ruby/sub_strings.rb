def substrings(word, array)
  word   = word.downcase
  result = {}

  array.each do |substring|
    count = word.scan(substring).length

    result[substring] = count if count > 0
  end

  result
end

dictionary_my_ass = %w[below down go going horn how howdy it i low own part
                       partner sit]
p substrings('below', dictionary_my_ass)
p substrings("Howdy partner, sit down! How's it going?", dictionary_my_ass)
