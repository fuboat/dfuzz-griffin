select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_0.student_id3 as c0
      from 
        students as ref_0
            inner join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            on (ref_0.student_id2 LIKE
-- 1102520059
 ref_2.xxxxxxxx)
          left join students as ref_3
          on (ref_2.student_id4 = ref_3.student_id )
      where ((1<>1)) 
        or (EXISTS (
          select  
              ref_2.student_id4 as c0
            from 
              students3 as ref_4
                right join students3 as ref_5
                on (91 !=
-- 1804289383
 ref_4.student_id4)
            where EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_2.student_id4 as c1
                from 
                  students3 as ref_6
                where (ref_1.student_id <
-- 424238335
 ref_2.student_id4) 
                  or ((ref_5.student_id4 >
-- 1025202362
 ref_2.student_id4) 
                    or (ref_0.student_id is not NULL)))))) as subq_0
where (select student_id from students)
     ==
-- 1189641421
 90