# converting minutes into readable format

def convert_time(mins):
    hours = mins // 60
    remaining = mins % 60
    
    if hours == 0:
        return f"{remaining} minutes"
    elif remaining == 0:
        return f"{hours} hrs"
    else:
        return f"{hours} hrs {remaining} minutes"

# test
print(convert_time(130))