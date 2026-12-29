# lt_namedays

The Lithuanian name day calendar as a relation: ask for the names of a day, the days of a name, or enumerate all of them. A pack for SWI-Prolog 9, without dependencies.

```
?- pack_install(lt_namedays).
?- use_module(library(lt_namedays)).
?- nameday(6, 24, Name).
Name = 'Eiviltas' ;
Name = 'Janina' ;
Name = 'Jonas' ;  ...
?- name_dates(jonas, Dates).
```

Every exported predicate is documented in the source with PlDoc. Run the
tests with `swipl -p library=prolog -g run_tests -t halt test/test_lt_namedays.pl`.

Made by [dovanasuvardu.lt](https://dovanasuvardu.lt/) with the help of AI (Claude) and covered by unit tests.

License: BSD-2-Clause, see [LICENSE](LICENSE).
The list of names (`prolog/lt_namedays_data.pl`) is under CC BY-SA 4.0: it comes from the Lithuanian Wikipedia.
