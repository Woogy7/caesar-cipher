def ceasar_encode(text, increment)
  text_split = text.split('')
  encoded_text = []
  
  text_split.each do |letter|
    if letter.ord.between?(97, 122)
      encoded_text.push(((((letter.ord - 97) + increment) % 26) + 97).chr)
    elsif letter.ord.between?(65, 90)
      encoded_text.push(((((letter.ord - 65) + increment) % 26) + 65).chr)
    else
      encoded_text.push(letter)
    end
  end
  puts("encoded text is: #{encoded_text.join}")
  return encoded_text.join
end

def ceasar_decode(text, increment)
  text_split = text.split('')
  decoded_text = []
  
  text_split.each do |letter|
    if letter.ord.between?(97, 122)
      decoded_text.push(((((letter.ord - 97) - increment) % 26) + 97).chr)
    elsif letter.ord.between?(65, 90)
      decoded_text.push(((((letter.ord - 65) - increment) % 26) + 65).chr)
    else
      decoded_text.push(letter)
    end
  end
  puts("decoded text is: #{decoded_text.join}")
  return decoded_text.join
end

print("Enter a string: ")
user_text = gets.chomp
print("Enter an encoder increment: ")
user_increment = gets.chomp
user_increment = user_increment.to_i

encoded = ceasar_encode(user_text, user_increment)
decoded = ceasar_decode(encoded, user_increment)

