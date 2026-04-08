# removing duplicate characters manually

def remove_repeat_chars(text):
    final_str = ""
    
    for ch in text:
        if ch not in final_str:
            final_str += ch
            
    return final_str

print(remove_repeat_chars("analytics"))