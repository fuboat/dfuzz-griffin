select  
  subq_0.c2 as c0
from 
  students as ref_0
    right join (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.student_id4 as c2, 
                ref_1.xxxxxxxx as c3
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx is NULL) as subq_0
          right join students as ref_2
          on ((1=1))
        inner join students as ref_3
          inner join students3 as ref_4
            inner join students as ref_5
              left join students3 as ref_6
              on (49 >=
-- 1350490027
 ref_5.student_id2)
            on (ref_4.student_id4 = ref_6.student_id4 )
          on (ref_3.student_id = ref_6.student_id4 )
        on (subq_0.c1 =
-- 596516649
 ref_6.student_id4)
      inner join (select  
            56 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id as c4, 
            ref_7.student_id as c5, 
            ref_7.student_id3 as c6, 
            ref_7.student_id as c7
          from 
            students as ref_7
          where (((1<>1)) 
              or ((((1=1)) 
                  and (cast(null as TEXT) LIKE
-- 1967513926
 cast(null as TEXT))) 
                or ((1=1)))) 
            or (ref_7.student_id2 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                )) as subq_1
      on ((1=1))
    on (ref_0.student_id = ref_6.student_id4 )
where ref_4.xxxxxxxx LIKE
-- 2044897763
 ref_6.student_id4