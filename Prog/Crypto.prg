FUNCTION Enkrip(cToencrypt)

content=""

FOR e=1 to LEN(cToencrypt)
    m.ch = SUBSTR(cToencrypt,e,1)
    IF ASC(m.ch) < 123
         Content = Content + CHR(ASC(m.ch)+100)
      ELSE
        Content = Content + m.ch
      ENDIF
NEXT
	Return content
ENDFUNC

*******************************************
FUNCTION Dekrip(cTodecrypt)

content=""

FOR e=1 to LEN(cTodecrypt)
    m.ch = SUBSTR(cTodecrypt,e,1)
    IF ASC(m.ch) > 123
         Content = Content + CHR(ASC(m.ch)-100)
      ELSE
        Content = Content + m.ch
      ENDIF
NEXT
	return content 
ENDFUNC	