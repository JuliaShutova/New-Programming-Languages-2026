def csv = """gene,length,gc
BRCA1,81189,42.3
TP53,19149,48.9"""

def lines = csv.readLines()
def headers = lines[0].split(',')
def json = "[\n"

for (int i = 1; i < lines.size(); i++) {
    def values = lines[i].split(',')
    json += "  {"
    for (int j = 0; j < headers.size(); j++) {
        def val = values[j].trim()
        def formatted = val.isNumber() ? val : "\"${val}\""
        json += "\"${headers[j].trim()}\": ${formatted}"
        if (j < headers.size() - 1) json += ", "
    }
    json += "}"
    if (i < lines.size() - 1) json += ","
    json += "\n"
}

json += "]"
println(json)
