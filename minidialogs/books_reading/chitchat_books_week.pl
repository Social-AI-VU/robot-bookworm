%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   Demo given during Kinder boeken week for project Kickoff  %%%
%%%   NOTE: the lines with pause marker '\pau=' are skipped while executing the code using stub invoked by run-computer-robot.sh 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

minidialog(books_demo_intro, [type=functional, function=creation]).

move(books_demo_intro, s1, say).
text(books_demo_intro,  s1, "Hallo lieve kinderen van groep %group_level%, en hallo Juf %teacher_name%.").
leds(books_demo_intro,  s1, reset).
next(books_demo_intro,  s1, "true",  s2).


move(books_demo_intro, s2, say).
anim(books_demo_intro,  s2, file, 'resources/gestures/wave1.json').
leds(books_demo_intro,  s2, reset).
next(books_demo_intro,  s2, "true",  s3).

move(books_demo_intro, s3, question).
moveConfig(books_demo_intro, s3, [type=openend, context='answer_open', inputModality=[speech=1]]).
%Add waving/bending
text(books_demo_intro, s3, "Weet je nog dat ik een tijdje geleden bij jou in de klas was, en vroeg om me te helpen om goede grappen te leren maken?").
next(books_demo_intro, s3, "success", s4).
next(books_demo_intro, s3, "fail", s4).


minidialog(books_demo_teacher, [type=humor_experiment, function=joke]).
move(books_demo_teacher, s1, say).
text(books_demo_teacher, s1, "Mijn eerste grapje is eigelijk een verhaal. Dit gaat over een meisje dat elke dag een 'drop' snoepje naar school meeneemt.").
next(books_demo_teacher, s1, "true",  s2).


