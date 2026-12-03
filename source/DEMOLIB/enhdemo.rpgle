**FREE
// CALL ENHDEMO: the enhanced 5250 interface (see QDDSSRC/ENHDEMOD). Make choices, press Enter
// or OK, and the summary shows in a window over them; F3 or Exit ends it.
ctl-opt dftactgrp(*no);

dcl-f enhdemod workstn;

dow not *in03;
  exfmt main;
  if *in03;
    leave;
  endif;
  summarize();
  exfmt summary;
enddo;
*inlr = *on;
return;

// The window's fields, from what was chosen.
dcl-proc summarize;
  dcl-s extras varchar(60);

  sname = name;
  select;
    when color = 1;
      scolor = 'Red';
    when color = 2;
      scolor = 'Green';
    when color = 3;
      scolor = 'Blue';
    when color = 4;
      scolor = 'Yellow';
    when color = 5;
      scolor = 'Purple';
    when color = 6;
      scolor = 'Orange';
    other;
      scolor = '(none)';
  endsl;
  extras = '';
  if xtra1 = 1;
    extras = extras + ', gift wrap';
  endif;
  if xtra2 = 1;
    extras = extras + ', express delivery';
  endif;
  if xtra3 = 1;
    extras = extras + ', printed receipt';
  endif;
  if extras = '';
    sextras = '(none)';
  else;
    sextras = %subst(extras: 3);
  endif;
  snotes = notes;
end-proc;
