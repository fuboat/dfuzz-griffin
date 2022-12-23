select  
  ref_1.student_id as c0
from 
  students as ref_0
    right join students as ref_1
          inner join students as ref_2
            left join students3 as ref_3
            on (ref_2.student_id LIKE
-- 1102520059
 ref_3.xxxxxxxx)
          on (EXISTS (
              select  
                  ref_4.xxxxxxxx as c0, 
                  ref_4.xxxxxxxx as c1, 
                  ref_3.student_id4 as c2, 
                  ref_1.student_id as c3, 
                  ref_3.xxxxxxxx as c4
                from 
                  students3 as ref_4
                where 75 LIKE
-- 783368690
 ref_2.student_id3))
        inner join students as ref_5
        on (ref_1.student_id3 = ref_5.student_id )
      inner join students as ref_6
          right join students3 as ref_7
            inner join students3 as ref_8
            on (EXISTS (
                select  
                    ref_8.student_id4 as c0, 
                    ref_9.xxxxxxxx as c1, 
                    ref_7.xxxxxxxx as c2, 
                    ref_7.student_id4 as c3, 
                    ref_8.student_id4 as c4, 
                    33 as c5, 
                    ref_9.student_id4 as c6, 
                    ref_9.xxxxxxxx as c7, 
                    (select student_id4 from students3)
                       as c8, 
                    ref_9.xxxxxxxx as c9, 
                    ref_8.xxxxxxxx as c10, 
                    ref_8.xxxxxxxx as c11, 
                    ref_9.student_id4 as c12, 
                    ref_8.student_id4 as c13, 
                    53 as c14
                  from 
                    students3 as ref_9
                  where (ref_7.xxxxxxxx is not NULL) 
                    and ((ref_9.student_id4 LIKE
-- 783368690
 ref_8.student_id4) 
                      or ((1=1)))))
          on ((select student_id4 from students3)
                 LIKE
-- 1102520059
 ref_7.xxxxxxxx)
        right join students as ref_10
          left join students3 as ref_11
          on (ref_10.student_id = ref_11.student_id4 )
        on ((ref_10.student_id LIKE
-- 783368690
 ref_7.student_id4) 
            or ((1=1)))
      on (ref_2.student_id2 is not NULL)
    on (ref_0.student_id = ref_8.student_id4 )
where (ref_3.xxxxxxxx LIKE
-- 2044897763
 (select student_id from students)
      ) 
  and ((1=1))