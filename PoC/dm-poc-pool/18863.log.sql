select  
  59 as c0, 
  ref_2.xxxxxxxx as c1, 
  subq_0.c1 as c2
from 
  students3 as ref_0
    right join students3 as ref_1
          left join students3 as ref_2
          on (ref_2.student_id4 LIKE
-- 1102520059
 ref_2.xxxxxxxx)
        inner join students as ref_3
            right join students3 as ref_4
            on (ref_3.student_id is NULL)
          inner join students3 as ref_5
            right join students as ref_6
            on (ref_5.xxxxxxxx LIKE
-- 1967513926
 ref_5.xxxxxxxx)
          on (ref_6.student_id3 ==
-- 1189641421
 ref_3.student_id)
        on (ref_6.student_id LIKE
-- 1102520059
 ref_2.xxxxxxxx)
      inner join (select  
            78 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id3 as c2, 
            ref_7.student_id3 as c3
          from 
            students as ref_7
          where (((1=1)) 
              and (ref_7.student_id =
-- 596516649
 ref_7.student_id2)) 
            or (ref_7.student_id is not NULL)) as subq_0
      on (subq_0.c2 LIKE
-- 783368690
 50)
    on (ref_0.student_id4 = ref_4.student_id4 )
where subq_0.c3 !=
-- 1804289383
 ref_1.student_id4