select  
  subq_1.c0 as c0, 
  case when subq_1.c1 LIKE
-- 783368690
 (select student_id4 from students3)
         then 41 else 41 end
     as c1, 
  subq_1.c1 as c2, 
  subq_1.c1 as c3
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.student_id4 as c1
      from 
        students3 as ref_0
              inner join students as ref_1
                right join students as ref_2
                on ((1<>1))
              on (ref_0.student_id4 = ref_1.student_id )
            right join students3 as ref_3
              inner join students as ref_4
              on (ref_3.xxxxxxxx is not NULL)
            on (ref_2.student_id3 = ref_4.student_id )
          left join (select  
                ref_5.student_id4 as c0
              from 
                students3 as ref_5
              where ref_5.xxxxxxxx is not NULL) as subq_0
          on (ref_1.student_id3 = subq_0.c0 )
      where ref_0.student_id4 is not NULL) as subq_1
where ((subq_1.c1 <>
-- 1649760492
 22) 
    and (subq_1.c1 !=
-- 1804289383
 subq_1.c1)) 
  or ((1<>1))