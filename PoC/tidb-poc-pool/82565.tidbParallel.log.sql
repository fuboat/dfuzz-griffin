select  
  subq_0.c0 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        case when (ref_0.student_id3 is not NULL) 
            and ((ref_0.student_id2 AND
-- 144953737
 ref_1.student_id2) 
              or (ref_3.student_id =
-- 1527437933
 (select xxxxxxxx from students3)
                  )) then ref_0.student_id3 else ref_0.student_id3 end
           as c0, 
        ref_0.student_id2 as c1
      from 
        students as ref_0
          inner join students as ref_1
              right join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 is not NULL)
              on (ref_2.student_id3 is not NULL)
            right join students as ref_4
            on ((select ttt from students3)
                   =
-- 919705478
 null)
          on ((((1=1)) 
                and (null <=
-- 687584422
 null)) 
              and (((ref_1.student_id2 =
-- 1521658420
 null) 
                  and (ref_3.student_id3 %
-- 94071658
 null)) 
                or (ref_2.student_id is NULL)))
      where (cot
-- 1958031612
(
            null) /
-- 1989480506
 null) 
        or (null /
-- 582563003
 ref_4.student_id3)) as subq_0
where case when ((subq_0.c0 |
-- 1624535139
 CHARSET
-- 1000493298
(
            null)) 
        or (null MOD
-- 409829575
 subq_0.c0)) 
      or ((select xxxxxxxx from students3)
           %
-- 1695441043
 nullif(VALUES
-- 887528615
(
            subq_0.c1),
          null)) then case when (null MOD
-- 592112651
 null) 
        or ((subq_0.c0 <=
-- 2116674016
 null) 
          and ((1=1))) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when (null MOD
-- 592112651
 null) 
        or ((subq_0.c0 <=
-- 2116674016
 null) 
          and ((1=1))) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     &
-- 87110863
 subq_0.c1