select  
  ref_2.student_id3 as c0, 
  ref_5.student_id3 as c1, 
  ref_4.student_id as c2, 
  ref_5.student_id3 as c3, 
  ref_1.student_id2 as c4, 
  ref_3.student_id2 as c5, 
  case when ((subq_0.c2 >
-- 1990377500
 null) 
        and (ref_5.student_id3 !=
-- 1278893608
 nullif(ref_4.student_id2,
            94))) 
      and ((select student_id4 from students3)
           <>
-- 1721446521
 null) then ref_2.student_id else ref_2.student_id end
     as c6
from 
  (select  
            (select ttt from students3)
               as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
          where (1=1)) as subq_0
      left join students as ref_1
        left join students as ref_2
            right join students as ref_3
            on (ref_2.student_id is NULL)
          left join students as ref_4
          on (((ref_3.student_id2 is NULL) 
                or (ref_2.student_id is not NULL)) 
              and (ref_3.student_id3 is NULL))
        on (ref_1.student_id = ref_4.student_id )
      on (ref_4.student_id |
-- 1222118486
 (select xxxxxxxx from students3)
            )
    inner join students as ref_5
    on (ref_2.student_id2 >
-- 1484375282
 VALUES
-- 1718740855
(
          subq_0.c0))
where EXISTS (
  select  
      ref_3.student_id3 as c0, 
      ref_5.student_id as c1, 
      subq_0.c1 as c2, 
      subq_1.c4 as c3
    from 
      (select  
            ref_6.student_id4 as c0, 
            subq_0.c2 as c1, 
            subq_0.c2 as c2, 
            subq_0.c0 as c3, 
            ref_6.ttt as c4, 
            ref_3.student_id as c5, 
            ref_1.student_id3 as c6, 
            ref_3.student_id3 as c7, 
            ref_4.student_id as c8, 
            ref_4.student_id as c9, 
            ref_1.student_id as c10, 
            ref_1.student_id2 as c11, 
            ref_4.student_id2 as c12, 
            ref_2.student_id3 as c13, 
            subq_0.c2 as c14, 
            subq_0.c1 as c15, 
            ref_4.student_id as c16
          from 
            students3 as ref_6
          where ref_6.student_id4 &&
-- 1123914005
 ref_6.xxxxxxxx) as subq_1
    where subq_1.c0 ^
-- 1536932342
 subq_1.c1)