select  
  subq_0.c0 as c0, 
  ref_5.student_id3 as c1, 
  ref_2.student_id2 as c2, 
  ref_2.student_id3 as c3, 
  ref_0.student_id4 as c4, 
  case when subq_0.c1 &&
-- 2108911563
 ref_5.student_id then subq_1.c4 else subq_1.c4 end
     as c5, 
  62 as c6, 
  repeat
-- 398204190
(
    subq_1.c4,
    ref_0.ttt) as c7
from 
  students3 as ref_0
      left join (select  
            12 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id3 as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id3 as c8, 
            ref_1.student_id2 as c9, 
            47 as c10, 
            ref_1.student_id as c11, 
            ref_1.student_id2 as c12, 
            ref_1.student_id as c13
          from 
            students as ref_1
          where ((1=1)) 
            and (ref_1.student_id2 is NULL)) as subq_0
      on (ref_0.xxxxxxxx is NULL)
    left join students as ref_2
      inner join (select  
              ref_3.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_3.student_id4 as c2, 
              ref_4.student_id4 as c3, 
              ref_4.xxxxxxxx as c4, 
              ref_4.xxxxxxxx as c5
            from 
              students3 as ref_3
                left join students3 as ref_4
                on ((ref_3.student_id4 /
-- 914576914
 ref_4.xxxxxxxx) 
                    or ((1=1)))
            where (select ttt from students3)
                 is not NULL) as subq_1
        inner join students as ref_5
        on ((select ttt from students3)
               MOD
-- 719824015
 null)
      on (ref_5.student_id ||
-- 481651341
 (select ttt from students3)
            )
    on ((ref_0.xxxxxxxx MOD
-- 1273707662
 subq_0.c13) 
        and (subq_0.c7 |
-- 1799906078
 subq_1.c5))
where (nullif(ref_0.xxxxxxxx,
      subq_1.c5) ||
-- 1576223060
 subq_1.c5) 
  and (((ref_2.student_id is NULL) 
      or (subq_0.c10 &&
-- 1744893147
 VALUES
-- 529106038
(
          ref_2.student_id2))) 
    and ((ref_2.student_id2 >=
-- 95737916
 ref_0.xxxxxxxx) 
      and (ref_0.ttt ||
-- 87184889
 (select xxxxxxxx from students3)
          )))