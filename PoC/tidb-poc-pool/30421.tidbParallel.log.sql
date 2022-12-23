select  
  case when subq_0.c1 >=
-- 114723506
 (select xxxxxxxx from students3)
         then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_2.ttt as c1, 
        ref_5.student_id2 as c2
      from 
        students as ref_0
                inner join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
              right join students3 as ref_2
              on ((1<>1))
            right join students3 as ref_3
            on ((1=1))
          right join students3 as ref_4
            right join students as ref_5
            on (ref_4.student_id4 = ref_5.student_id )
          on (ref_3.student_id4 is NULL)
      where (1=1)) as subq_0
where ((VALUES
-- 1791559189
(
        subq_0.c0) is NULL) 
    or ((subq_0.c1 &
-- 84353895
 subq_0.c1) 
      or (((select student_id4 from students3)
             >
-- 882160379
 subq_0.c0) 
        and (((1=1)) 
          and (subq_0.c0 OR
-- 104152274
 subq_0.c2))))) 
  and (subq_0.c1 |
-- 371653516
 subq_0.c2)