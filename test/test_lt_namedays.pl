:- encoding(utf8).
:- use_module(library(plunit)).
:- use_module(library(aggregate)).
:- use_module(library(lt_namedays)).
:- use_module(library(lt_namedays_data)).
:- begin_tests(lt_namedays).
test(jonines, true(memberchk('Jonas', N))) :- namedays(6, 24, N).
test(relation, nondet) :- nameday(6, 24, 'Jonas').
test(dates, true(memberchk(6-24, D))) :- name_dates(jonas, D).
test(lithuanian_case, true(memberchk(1-1, D))) :- name_dates('ARVAIDĖ', D).
test(days, true(N >= 365)) :- aggregate_all(count, day_names(_, _, _), N).
test(valid, true) :- forall(day_names(M, D, L), (between(1, 12, M), between(1, 31, D), L = [_|_])).
test(unknown, D == []) :- name_dates('Xyz', D).
test(no_day, fail) :- namedays(2, 30, _).
test(date, true(A == B)) :- namedays_on(date(2027,6,24), A), namedays(6, 24, B).
test(stamp, true(is_list(N))) :- get_time(T), namedays_on(T, N).
test(type, error(type_error(integer, june))) :- namedays(june, 24, _).
:- end_tests(lt_namedays).
