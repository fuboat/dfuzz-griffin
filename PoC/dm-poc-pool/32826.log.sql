select  
  (select student_id4 from students3)
     as c0, 
  ref_0.student_id3 as c1, 
  ref_6.student_id4 as c2, 
  ref_5.student_id as c3
from 
  students as ref_0
        left join (select  
                ref_1.student_id4 as c0, 
                ref_1.xxxxxxxx as c1, 
                ref_1.student_id4 as c2
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx LIKE
-- 1967513926
 ref_1.xxxxxxxx) as subq_0
          inner join students as ref_2
          on (((ref_2.student_id3 LIKE
-- 1102520059
 subq_0.c1) 
                and ((ref_2.student_id2 !=
-- 1804289383
 subq_0.c0) 
                  or (8 is NULL))) 
              or (subq_0.c0 LIKE
-- 783368690
 ref_2.student_id2))
        on (ref_2.student_id3 <>
-- 1649760492
 ref_2.student_id3)
      inner join students as ref_3
        inner join students3 as ref_4
          inner join students as ref_5
            right join students3 as ref_6
            on ((1<>1))
          on (ref_5.student_id is NULL)
        on (ref_3.student_id = ref_4.student_id4 )
      on (((1=1)) 
          and (((1=1)) 
            and (subq_0.c0 >
-- 1025202362
 ref_0.student_id)))
    left join (select  
          ref_7.student_id as c0, 
          ref_7.student_id3 as c1
        from 
          students as ref_7
        where ref_7.student_id3 is not NULL) as subq_1
    on (ref_0.student_id3 = subq_1.c0 )
where ref_2.student_id2 is NULL