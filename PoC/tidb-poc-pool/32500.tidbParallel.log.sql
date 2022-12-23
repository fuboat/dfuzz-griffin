select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id2 from students)
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  (select student_id2 from students)
     as c7, 
  ceiling
-- 1738713426
(
    case when (1<>1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_2.student_id as c1
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.ttt >=
-- 85589907
 ref_1.ttt)
          inner join students as ref_2
          on ((((ref_1.ttt &
-- 1035835864
 ref_2.student_id3) 
                  and ((1=1))) 
                or ((select ttt from students3)
                     is not NULL)) 
              and (ref_1.ttt >=
-- 85589907
 null))
      where (null OR
-- 990302429
 ref_1.ttt) 
        and ((ref_2.student_id2 is not NULL) 
          or (ref_1.xxxxxxxx &
-- 1902069167
 ref_1.ttt))) as subq_0
where PERIOD_DIFF
-- 991044435
(
    subq_0.c1,
    atan
-- 1676279838
(
      case when 50 is NULL then VALUES
-- 1969732026
(
          subq_0.c0) else VALUES
-- 1969732026
(
          subq_0.c0) end
        ,
      (select ttt from students3)
        )) OR
-- 833967044
 (select xxxxxxxx from students3)
    