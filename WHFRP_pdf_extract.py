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
  for i in range(221,230):
    page = doc.load_page(i)
    text = page.get_text('text')
    print('----------',i)
    #print(page_text)
    lines = text.splitlines()
    #each page's puretext derivative varies slightly by odd or even page numbers
    if(i%2==0):
      del lines[0:3] #delete superfluous lines
      print(lines[0], lines[1])
    else:
      del lines[0:1]
      for idx,line in enumerate(lines):
        #baller, this language is NICE when it's nice.
        print(str(idx) + ": " + line)
      #print(lines)
  
    #print(lines[0:10]) 
    
  return 0
#print(json)

      

if __name__ == '__main__':
  sys.exit(main())
