select  
  ref_5.student_id3 as c0, 
  ref_2.xxxxxxxx as c1, 
  ref_4.student_id3 as c2
from 
  students3 as ref_0
        inner join (select  
              ref_1.student_id4 as c0, 
              ref_1.student_id4 as c1, 
              ref_1.xxxxxxxx as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.student_id4 as c4
            from 
              students3 as ref_1
            where ref_1.student_id4 !=
-- 1804289383
 ref_1.student_id4) as subq_0
        on (subq_0.c1 <=
-- 719885386
 subq_0.c1)
      inner join students3 as ref_2
        inner join students as ref_3
              inner join students as ref_4
              on (((select xxxxxxxx from students3)
                       LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_4.student_id3 is NULL))
            inner join students as ref_5
            on (ref_3.student_id = ref_5.student_id )
          left join students as ref_6
          on (ref_5.student_id = ref_6.student_id )
        on (ref_2.student_id4 = ref_3.student_id )
      on (ref_5.student_id LIKE
-- 783368690
 ref_5.student_id2)
    left join students as ref_7
    on (subq_0.c0 = ref_7.student_id )
where subq_0.c1 ==
-- 1189641421
 subq_0.c1