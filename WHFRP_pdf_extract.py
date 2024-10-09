#python 3.9

import fitz
import sys

#OK HERE'S THE PLAN
#read a page and get it's text. Iterate through the lines of the text looking
#for particular bits of info. Collect them in a hashmap or dictionary or something.
#Once it looks like there's enough info to constitute a whole career - format all
#bits to fix the fucked up formatting from the pdf and stick it in an array to
#write out later.
#Once the iteration from page 32 -> 60 is done then the basic careers have been
#handled. 
#Handling the anointed priests page is going to be irritating. Will probably
#require onceoff code.
#the remaining careers (page 65 -> 87) can be dealt with by repeating the
#code from before.
#Output should be in JSON format if possible. Makes it more transportable
#blocks = page.get_text('blocks')
#for b in blocks:

def main() -> int:
  doc = fitz.open('/home/hb/Desktop/WHFRP_Career_Compendium.pdf')
  print(doc.page_count)
  for i in range(6,9):
    page = doc.load_page(i)
    text = page.get_text('text')
    blocks = page.get_text('blocks')
    print('----------',i)
    ##print(blocks)
    lines = text.splitlines()
    for idx,line in enumerate(lines):
      #baller, this language is NICE when it's nice.
      lowLine = line.lower()
      if (lowLine != "careers" and lowLine.isnumeric() == False 
           and lowLine != "advanced" and lowLine != "basic"):
        print(str(idx) + ": " + line)
        break
      #print(lines)
    #for j, block in enumerate(blocks):
    #  print(str(j) + ": " + str(block))
  
    #print(lines[0:10]) 
    
  return 0
#print(json)

      

if __name__ == '__main__':
  sys.exit(main())
