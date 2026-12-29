:- module(lt_namedays,
          [ nameday/3,             % ?Month, ?Day, ?Name
            namedays/3,            % +Month, +Day, -Names
            name_dates/2,          % +Name, -Dates
            namedays_on/2          % +Date, -Names
          ]).
:- encoding(utf8).
:- use_module(library(error)).
:- use_module(library(lt_namedays_data)).

/** <module> Lithuanian name days

The list of names comes from the Lithuanian Wikipedia (CC BY-SA 4.0) and
was compiled by dovanasuvardu.lt.
*/

%!  nameday(?Month, ?Day, ?Name) is nondet.
%
%   Name has its name day on the given day. Name is an atom with a capital
%   first letter, such as 'Jonas'.

nameday(Month, Day, Name) :-
    day_names(Month, Day, Names),
    member(Name, Names).

%!  namedays(+Month, +Day, -Names) is semidet.
%
%   Names is the list of names of a day. Fails if there is no such day.

namedays(Month, Day, Names) :-
    must_be(integer, Month),
    must_be(integer, Day),
    day_names(Month, Day, Names),
    !.

%!  name_dates(+Name, -Dates) is det.
%
%   Dates is the list of Month-Day pairs of a name in calendar order. The
%   case of Name does not matter, Lithuanian letters do.

name_dates(Name, Dates) :-
    must_be(atomic, Name),
    downcase_atom(Name, Wanted),
    findall(Month-Day,
            ( nameday(Month, Day, Known),
              downcase_atom(Known, Wanted)
            ),
            Dates0),
    sort(Dates0, Dates).

%!  namedays_on(+Date, -Names) is semidet.
%
%   Names of a date(Year, Month, Day) term or of a time stamp.

namedays_on(date(_, Month, Day), Names) :-
    !,
    namedays(Month, Day, Names).
namedays_on(Stamp, Names) :-
    must_be(number, Stamp),
    stamp_date_time(Stamp, DateTime, local),
    date_time_value(date, DateTime, Date),
    namedays_on(Date, Names).
