select  
  subq_0.c0 as c0, 
  subq_0.c6 as c1, 
  subq_0.c1 as c2
from 
  (select  
        9 as c0, 
        ref_7.student_id4 as c1, 
        ref_7.xxxxxxxx as c2, 
        ref_5.student_id4 as c3, 
        ref_4.xxxxxxxx as c4, 
        ref_1.student_id4 as c5, 
        ref_6.student_id as c6, 
        ref_5.student_id4 as c7, 
        ref_5.student_id4 as c8, 
        ref_4.xxxxxxxx as c9, 
        ref_3.student_id3 as c10, 
        8 as c11
      from 
        students3 as ref_0
                inner join students3 as ref_1
                on (EXISTS (
                    select  
                        ref_1.student_id4 as c0
                      from 
                        students as ref_2
                      where 26 !=
-- 1804289383
 26))
              left join students as ref_3
              on (ref_3.student_id3 !=
-- 1804289383
 ref_3.student_id2)
            inner join students3 as ref_4
              inner join students3 as ref_5
                inner join students as ref_6
                  right join students3 as ref_7
                  on ((1=1))
                on (ref_6.student_id is NULL)
              on (ref_4.student_id4 = ref_7.student_id4 )
            on (ref_3.student_id3 = ref_6.student_id )
          left join students3 as ref_8
          on (ref_6.student_id = ref_8.student_id4 )
      where ref_0.xxxxxxxx is NULL) as subq_0
where subq_0.c6 >=
-- 1350490027
 subq_0.c11