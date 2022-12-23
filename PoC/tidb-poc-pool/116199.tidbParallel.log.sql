select  
  ref_4.student_id2 as c0, 
  ref_4.student_id2 as c1, 
  ref_4.student_id3 as c2
from 
  (select  
          87 as c0, 
          ref_3.student_id4 as c1, 
          ref_2.student_id4 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_1.student_id2 as c4, 
          ref_3.ttt as c5, 
          ref_0.student_id2 as c6, 
          (select student_id3 from students)
             as c7
        from 
          students as ref_0
            right join students as ref_1
              left join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.ttt *
-- 269455306
 ref_2.ttt)
              on ((1=1))
            on (((ref_2.ttt >
-- 1046741222
 ref_3.xxxxxxxx) 
                  or (ref_0.student_id2 <=
-- 1977648522
 ref_2.xxxxxxxx)) 
                or (ref_2.xxxxxxxx XOR
-- 1983228458
 (select student_id4 from students3)
                    ))
        where ref_0.student_id is NULL) as subq_0
    left join students as ref_4
    on ((subq_0.c5 =
-- 1065103348
 VALUES
-- 925357509
(
            subq_0.c5)) 
        or (((1<>1)) 
          or (subq_0.c6 is NULL)))
where (coalesce(case when subq_0.c5 <=
-- 1450573622
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      (select xxxxxxxx from students3)
        ) %
-- 572660336
 case when (select xxxxxxxx from students3)
           <
-- 1285228804
 (select xxxxxxxx from students3)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) 
  or (ref_4.student_id2 is not NULL)