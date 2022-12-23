select  
  22 as c0, 
  nullif(ref_4.student_id2,
    case when (EXISTS (
          select  
              ref_1.student_id as c0, 
              ref_9.ttt as c1, 
              ref_10.xxxxxxxx as c2, 
              ref_0.student_id4 as c3, 
              ref_0.student_id4 as c4, 
              ref_3.student_id3 as c5, 
              ref_9.ttt as c6, 
              ref_8.ttt as c7, 
              ref_9.xxxxxxxx as c8, 
              ref_1.student_id3 as c9, 
              ref_6.student_id3 as c10, 
              ref_0.student_id4 as c11
            from 
              students3 as ref_8
                  left join students3 as ref_9
                  on (ref_8.ttt = ref_9.ttt )
                right join students3 as ref_10
                on (ref_9.xxxxxxxx LIKE
-- 1900553541
 ref_5.student_id2)
            where ref_3.student_id3 is not NULL)) 
        and (ref_2.ttt &
-- 939819582
 ref_0.ttt) then ref_6.student_id else ref_6.student_id end
      ) as c1
from 
  students3 as ref_0
      left join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id is NULL)
            right join students as ref_3
            on (ref_2.xxxxxxxx is NULL)
          left join students as ref_4
            inner join students as ref_5
            on (ref_4.student_id2 is not NULL)
          on (ref_2.ttt >
-- 2114937732
 ref_2.xxxxxxxx)
        right join students as ref_6
        on (ref_1.student_id2 is not NULL)
      on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
    right join (select  
          ref_7.student_id as c0, 
          ref_7.student_id3 as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id3 as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id3 as c5, 
          ref_7.student_id3 as c6, 
          ref_7.student_id as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id3 as c9, 
          ref_7.student_id2 as c10, 
          ref_7.student_id3 as c11
        from 
          students as ref_7
        where (select xxxxxxxx from students3)
             &
-- 1036140795
 (select student_id4 from students3)
            ) as subq_0
    on ((ref_2.xxxxxxxx ^
-- 1047372231
 ref_2.ttt) 
        and (ref_0.xxxxxxxx =
-- 1414647625
 subq_0.c11))
where ref_5.student_id3 <=
-- 1238433452
 VALUES
-- 1334600469
(
    ref_2.ttt)