select  
  80 as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  COALESCE
-- 935417405
(
    nullif(subq_0.c6,
      subq_0.c6),
    subq_0.c3) as c4, 
  subq_0.c1 as c5, 
  case when subq_0.c3 ^
-- 1894120867
 subq_0.c3 then subq_0.c2 else subq_0.c2 end
     as c6, 
  subq_0.c4 as c7, 
  subq_0.c3 as c8, 
  subq_0.c0 as c9, 
  case when subq_0.c1 *
-- 933773484
 case when (1=1) then (select ttt from students3)
           else (select ttt from students3)
           end
         then subq_0.c0 else subq_0.c0 end
     as c10, 
  subq_0.c4 as c11
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_3.xxxxxxxx as c1, 
        (select student_id4 from students3)
           as c2, 
        ref_0.student_id2 as c3, 
        VALUES
-- 1004152226
(
          ref_3.ttt) as c4, 
        ref_5.student_id2 as c5, 
        ref_3.xxxxxxxx as c6
      from 
        students as ref_0
          right join students3 as ref_1
              left join students as ref_2
              on (ref_1.ttt XOR
-- 1537387453
 ref_1.ttt)
            left join students3 as ref_3
                inner join students as ref_4
                on ((ref_3.ttt <=
-- 1870725893
 ref_3.student_id4) 
                    or (ref_4.student_id3 is NULL))
              inner join students as ref_5
              on (ref_4.student_id2 = ref_5.student_id )
            on (ref_2.student_id2 = ref_3.student_id4 )
          on ((ref_1.student_id4 ||
-- 1365468160
 ref_1.ttt) 
              or (ref_0.student_id3 is not NULL))
      where (1=1)) as subq_0
where subq_0.c0 <
-- 2132885249
 case when ((select student_id3 from students)
           is not NULL) 
      and ((null >
-- 1469703419
 subq_0.c4) 
        or (subq_0.c1 is not NULL)) then subq_0.c6 else subq_0.c6 end
    