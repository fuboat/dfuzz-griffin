select  
  ref_6.student_id4 as c0, 
  subq_0.c5 as c1, 
  ref_5.student_id as c2, 
  ref_5.student_id2 as c3, 
  ref_4.student_id3 as c4
from 
  students3 as ref_0
    inner join students as ref_1
      right join (select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_2.student_id3 as c3, 
                ref_2.student_id as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id3 as c6
              from 
                students as ref_2
              where ((ref_2.student_id <>
-- 1649760492
 ref_2.student_id3) 
                  or (ref_2.student_id3 is NULL)) 
                or (ref_2.student_id2 is not NULL)) as subq_0
          inner join students3 as ref_3
            right join students as ref_4
                inner join students as ref_5
                on (ref_4.student_id = ref_5.student_id )
              inner join students3 as ref_6
              on ((1=1))
            on (ref_3.student_id4 = ref_4.student_id )
          on (subq_0.c5 = ref_5.student_id )
        inner join students as ref_7
        on (ref_5.student_id3 = ref_7.student_id )
      on (ref_1.student_id = ref_7.student_id )
    on (ref_6.student_id4 >=
-- 1350490027
 ref_5.student_id2)
where (1=1)