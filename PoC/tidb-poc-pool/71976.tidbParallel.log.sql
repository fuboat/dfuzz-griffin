select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1, 
  subq_0.c8 as c2, 
  nullif(subq_0.c2,
    subq_0.c2) as c3, 
  subq_0.c1 as c4, 
  subq_0.c7 as c5, 
  subq_0.c4 as c6
from 
  (select  
        (select student_id3 from students)
           as c0, 
        ref_4.student_id4 as c1, 
        ref_4.xxxxxxxx as c2, 
        ref_6.student_id2 as c3, 
        (select student_id4 from students3)
           as c4, 
        ref_6.student_id3 as c5, 
        (select student_id3 from students)
           as c6, 
        ref_6.student_id as c7, 
        ref_4.xxxxxxxx as c8
      from 
        students3 as ref_0
                left join students as ref_1
                on (ref_0.ttt =
-- 376544687
 null)
              left join students3 as ref_2
              on (((ref_1.student_id3 LIKE
-- 461669460
 ref_0.xxxxxxxx) 
                    and (ref_2.ttt >=
-- 76912470
 ref_2.xxxxxxxx)) 
                  and (ref_2.xxxxxxxx is NULL))
            left join students as ref_3
            on ((1=1))
          inner join students3 as ref_4
              inner join students as ref_5
              on (ref_4.xxxxxxxx OR
-- 444843023
 ref_4.ttt)
            inner join students as ref_6
              inner join students as ref_7
              on (((1<>1)) 
                  or ((1=1)))
            on (ref_5.student_id = ref_7.student_id )
          on (ref_2.ttt <>
-- 17170620
 ref_1.student_id)
      where ref_4.xxxxxxxx AND
-- 641888835
 ref_2.xxxxxxxx) as subq_0
where (20 is NULL) 
  or ((BENCHMARK
-- 2013564810
(
        null,
        VALUES
-- 1472745083
(
          subq_0.c8)) ^
-- 2005944460
 null) 
    or (case when null LIKE
-- 494106348
 25 then 33 else 33 end
         <>
-- 868449659
 subq_0.c8))