select  
  subq_1.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id3 from students)
     as c2
from 
  (select  
          ref_4.student_id as c0, 
          (select ttt from students3)
             as c1
        from 
          students as ref_0
              right join students as ref_1
                inner join students3 as ref_2
                on ((1=1))
              on (ref_0.student_id3 MOD
-- 1866000081
 ref_2.xxxxxxxx)
            inner join students3 as ref_3
                right join students as ref_4
                on ((ref_4.student_id2 =
-- 719346228
 ref_3.xxxxxxxx) 
                    and (ref_4.student_id3 is NULL))
              right join students3 as ref_5
                right join students3 as ref_6
                on ((1=1))
              on (ref_4.student_id2 = ref_6.student_id4 )
            on (ref_3.student_id4 MOD
-- 1081174232
 ref_3.ttt)
        where ref_6.xxxxxxxx |
-- 2032894977
 ref_3.ttt) as subq_0
    inner join (select  
          ref_9.student_id4 as c0
        from 
          students as ref_7
                inner join students3 as ref_8
                on (ref_8.ttt !=
-- 596516649
 ref_8.xxxxxxxx)
              left join students3 as ref_9
                inner join students as ref_10
                on (ref_10.student_id3 is not NULL)
              on (ref_8.xxxxxxxx = ref_9.xxxxxxxx )
            left join students3 as ref_11
            on ((1<>1))
        where ref_9.xxxxxxxx is NULL) as subq_1
    on (subq_0.c1 >=
-- 1411154259
 null)
where VALUES
-- 146266066
(
    subq_0.c1) <
-- 1789376348
 subq_0.c0