select  
  ref_4.ttt as c0, 
  coalesce((select student_id3 from students)
      ,
    subq_1.c5) as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id as c11, 
          case when ref_0.student_id3 >
-- 1558818427
 ref_0.student_id3 then ref_0.student_id2 else ref_0.student_id2 end
             as c12, 
          ref_0.student_id3 as c13
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             *
-- 2136888176
 (select xxxxxxxx from students3)
            ) as subq_0
    left join (select  
            ref_3.student_id as c0, 
            ref_1.student_id2 as c1, 
            57 as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id as c4, 
            ref_2.student_id2 as c5
          from 
            students as ref_1
              inner join students as ref_2
                left join students as ref_3
                on (ref_3.student_id3 is not NULL)
              on (ref_1.student_id2 is NULL)
          where (1<>1)) as subq_1
      inner join students3 as ref_4
      on ((1<>1))
    on (subq_0.c3 *
-- 2136888176
 ref_4.xxxxxxxx)
where (VALUES
-- 1948026123
(
      subq_0.c5) <
-- 1281205147
 POW
-- 1225930902
(
      subq_0.c5,
      ref_4.xxxxxxxx)) 
  and (case when ref_4.student_id4 &
-- 706345994
 ref_4.xxxxxxxx then ref_4.student_id4 else ref_4.student_id4 end
       is not NULL)