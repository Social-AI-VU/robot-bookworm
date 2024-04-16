%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% 	          Session 2:  implementation intention                       %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% An implementation intention is a self-regulatory strategy in the form of if-then-plans that can lead to better goal attainment, as well as create useful habits. 
% It is subordinate to goal intentions as it specifies the when, where and how portions of goal-directed behavior.

% Here we will create an engaging dialogue which apply the implementation intention strategy in a child friendly manner.
% Robot explains this strategy in playful way, and walks the child through the process of filling out the "boekenlegger"
%
% START
% Robot: "I have a special secret to share with you today! It's a magic trick to make reading even more fun and easier. Do you want to know what it is?"
% Child: "Yes!"
% Robot: "It's called the 'Super Reader Plan'/Reading Adventure Passport'/some other name! 
% It's like a treasure map that helps you decide when and where you'll read your new book. 
% And guess what? I have a special bookmark here for you to fill out that will help you make your very own Super Reader Plan/Reading Adventure Passport."

minidialog(implementation_intention, [type=guiding, function=reading_strategy]).
move(implementation_intention, s1, say).
text(implementation_intention,  s1, "Start").
next(implementation_intention,  s1, "true",  s2).

% BODY
% The robot directs the child in filling out the plan on the boekenlegger. The process is framed in playful way 
% The text of the boekenlegger should be something like 
% 🌟 When I Will Read:
%"I will read every day at __________ [time] in my special spot: __________ [place]."

% If I Feel Like a Super Reader:
% "I will read ________ pages."

% If I'm Not in the Mood:
% "Then, I will read at least ________ pages to keep the adventure going!"

% this passport is your "afspraak" with yourself – a plan for adventure, discovery, and the magic of reading!
%
% On the back side on the boekenlegger we can print general reading tips:
% 🌟 Magical Reading Tips 🌟
% **Find Your Perfect Spot**: Every adventurer needs a base camp. Find a cozy, quiet place where you can dive into your book without any interruptions. This is your reading nook!
% **Create a Routine**: Like setting out on a daily expedition, try to read at the same time every day. This helps turn reading into a habit, just like brushing your teeth!
% **Ask Questions**: Be curious! If you're wondering why something happened in the story or what a word means, write it down. You can explore the answers later, turning reading into a treasure hunt.
% **Share the Adventure**: Talk about the story with friends, family, or even your reading robot! Sharing what you've read makes the adventure even more exciting and can give you new insights.
% **Enjoy the Journey**: Remember, reading isn't a race. The goal is to enjoy the story and let your imagination soar. Take your time and savor the adventure.
% Happy Reading, Explorer! 📚✨
%

move(implementation_intention, s2, say).
text(implementation_intention, s2, "End.").

% END 
% Robot checks with the child if he finished and wraps up.
% Robot reads the general reading tips which are written on the back of the boekenlegger.
% Robot: "Brilliant! This passport is now your key to countless adventures. Each time you read, it will be a new journey. 
% Remember, every adventurer needs a bit of flexibility; if the seas are rough, it's okay to sail a shorter distance."
% ..
% Robot: "I can’t wait to hear about all the places you’ll go and the wonders you’ll discover. Happy adventuring, brave explorer!"

 