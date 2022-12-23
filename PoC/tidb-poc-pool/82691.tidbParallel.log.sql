select  
  subq_0.c14 as c0, 
  subq_0.c3 as c1, 
  coalesce(subq_0.c17,
    (select xxxxxxxx from students3)
      ) as c2, 
  48 as c3, 
  radians
-- 1059604592
(
    subq_0.c8) as c4, 
  subq_0.c12 as c5, 
  coalesce(BENCHMARK
-- 195620421
(
      subq_0.c17,
      subq_0.c7),
    subq_0.c11) as c6, 
  subq_0.c0 as c7, 
  subq_0.c11 as c8
from 
  (select  
        ref_6.ttt as c0, 
        ref_6.xxxxxxxx as c1, 
        (select student_id3 from students)
           as c2, 
        ref_2.student_id as c3, 
        92 as c4, 
        ref_6.ttt as c5, 
        ref_1.student_id3 as c6, 
        VALUES
-- 1043599384
(
          ref_4.xxxxxxxx) as c7, 
        3 as c8, 
        case when ref_2.student_id2 >=
-- 370751884
 ref_0.student_id2 then ref_5.ttt else ref_5.ttt end
           as c9, 
        ref_6.xxxxxxxx as c10, 
        ref_6.ttt as c11, 
        ref_2.student_id3 as c12, 
        ref_1.student_id3 as c13, 
        ref_3.student_id4 as c14, 
        ref_4.xxxxxxxx as c15, 
        ref_2.student_id as c16, 
        ref_3.xxxxxxxx as c17, 
        ref_6.ttt as c18
      from 
        students as ref_0
            right join students as ref_1
                right join students as ref_2
                  right join students3 as ref_3
                  on (ref_2.student_id2 = ref_3.student_id4 )
                on (ref_2.student_id3 is not NULL)
              right join students3 as ref_4
                inner join students3 as ref_5
                on (ref_4.ttt = ref_5.ttt )
              on ((1=1))
            on ((ref_4.ttt !=
-- 1146975669
 ref_3.xxxxxxxx) 
                and (ref_3.ttt is not NULL))
          inner join students3 as ref_6
          on (ref_3.student_id4 |
-- 1989753853
 ref_4.student_id4)
      where null OR
-- 1821351989
 ref_3.ttt) as subq_0
where subq_0.c7 %
-- 374967600
 subq_0.c9