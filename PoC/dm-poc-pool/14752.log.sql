select  
  ref_1.student_id4 as c0, 
  ref_4.student_id4 as c1, 
  ref_2.student_id3 as c2, 
  ref_0.student_id4 as c3, 
  MD5
-- 824272813
(
    cast(ref_1.xxxxxxxx as TEXT)) as c4, 
  ref_0.xxxxxxxx as c5, 
  ref_3.student_id2 as c6, 
  (select student_id from students)
     as c7
from 
  students3 as ref_0
        left join students3 as ref_1
              inner join students as ref_2
              on (ref_1.xxxxxxxx is not NULL)
            inner join students as ref_3
            on (ref_1.student_id4 !=
-- 1804289383
 ref_3.student_id)
          inner join students3 as ref_4
          on (((ref_3.student_id >=
-- 1350490027
 ref_3.student_id) 
                or ((ref_3.student_id2 =
-- 596516649
 ref_2.student_id) 
                  or (ref_2.student_id3 is not NULL))) 
              or ((1=1)))
        on (ref_3.student_id3 <
-- 424238335
 ref_1.student_id4)
      inner join students as ref_5
      on (ref_0.student_id4 = ref_5.student_id )
    left join (select  
          ref_6.student_id4 as c0
        from 
          students3 as ref_6
        where ref_6.student_id4 is not NULL) as subq_0
    on (ref_2.student_id3 = subq_0.c0 )
where ref_3.student_id3 >
-- 1025202362
 42