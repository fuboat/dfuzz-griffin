select  
  subq_0.c1 as c0, 
  case when subq_0.c5 MOD
-- 1941690360
 subq_0.c5 then subq_0.c0 else subq_0.c0 end
     as c1, 
  least
-- 985072486
(
    subq_0.c2,
    subq_0.c0) as c2, 
  subq_0.c4 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  subq_0.c7 as c6
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_2.student_id3 as c1, 
        DATE_FORMAT
-- 599529154
(
          null,
          ref_2.student_id) as c2, 
        10 as c3, 
        ref_0.student_id3 as c4, 
        ref_1.ttt as c5, 
        ref_0.student_id as c6, 
        REPEAT
-- 773748473
(
          ref_1.ttt,
          ref_1.xxxxxxxx) as c7
      from 
        students as ref_0
          inner join students3 as ref_1
              left join students as ref_2
              on (ref_1.ttt AND
-- 552910253
 ref_1.ttt)
            left join students as ref_3
            on ((ref_2.student_id3 is NULL) 
                or ((ref_2.student_id2 is NULL) 
                  and (((((1<>1)) 
                        or ((1=1))) 
                      or ((1=1))) 
                    and (ref_1.xxxxxxxx XOR
-- 712633417
 ref_2.student_id2))))
          on (ref_0.student_id3 = ref_1.student_id4 )
      where case when (ref_1.xxxxxxxx |
-- 937558955
 ref_2.student_id) 
            and (ref_1.ttt =
-- 296864819
 ref_3.student_id2) then ref_2.student_id else ref_2.student_id end
           <
-- 933110197
 VALUES
-- 30817357
(
          ref_1.ttt)) as subq_0
where subq_0.c4 !=
-- 1365180540
 case when coalesce(null,
        null) %
-- 1827336327
 subq_0.c7 then subq_0.c3 else subq_0.c3 end
    