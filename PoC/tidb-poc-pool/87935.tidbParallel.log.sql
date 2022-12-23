select  
  subq_0.c1 as c0, 
  ref_2.student_id3 as c1, 
  subq_1.c1 as c2, 
  case when (1=1) then ref_3.student_id2 else ref_3.student_id2 end
     as c3, 
  ref_3.student_id as c4
from 
  students as ref_0
        inner join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.ttt as c1
              from 
                students3 as ref_1
              where ref_1.ttt =
-- 697517721
 ref_1.xxxxxxxx) as subq_0
          right join students as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
              on ((1<>1))
            on (ref_2.student_id3 AND
-- 1448703729
 ref_4.ttt)
          on (ref_4.student_id4 AND
-- 861543921
 ref_3.student_id)
        on (ref_0.student_id = ref_2.student_id )
      inner join students3 as ref_5
      on (ref_5.xxxxxxxx is not NULL)
    right join (select  
          43 as c0, 
          (select student_id from students)
             as c1, 
          ref_6.student_id as c2
        from 
          students as ref_6
        where ((1=1)) 
          and ((select xxxxxxxx from students3)
               LIKE
-- 672655340
 (select xxxxxxxx from students3)
              )) as subq_1
    on (ref_4.xxxxxxxx =
-- 917679292
 ref_3.student_id3)
where (ref_5.ttt =
-- 1070575321
 VALUES
-- 1028676782
(
      ref_0.student_id3)) 
  and (ref_0.student_id3 is NULL)