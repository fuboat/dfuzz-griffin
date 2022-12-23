select  
  ref_0.ttt as c0
from 
  students3 as ref_0
      left join (select  
            ref_2.ttt as c0
          from 
            students as ref_1
              inner join students3 as ref_2
              on (ref_2.xxxxxxxx ||
-- 524133589
 ref_2.student_id4)
          where ref_2.student_id4 OR
-- 1877565100
 ref_1.student_id3) as subq_0
      on (ref_0.student_id4 is NULL)
    right join students as ref_3
        right join (select  
                92 as c0, 
                ref_5.student_id3 as c1, 
                ref_4.student_id3 as c2, 
                ref_5.student_id3 as c3, 
                ref_5.student_id3 as c4, 
                ref_5.student_id3 as c5
              from 
                students as ref_4
                  inner join students as ref_5
                  on (null XOR
-- 1112720090
 ref_5.student_id3)
              where ref_4.student_id3 is not NULL) as subq_1
          inner join students3 as ref_6
          on (ref_6.ttt ^
-- 2037770478
 subq_1.c1)
        on (ref_3.student_id = ref_6.student_id4 )
      right join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id3 as c1, 
            ref_7.student_id as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id3 as c4, 
            ref_7.student_id3 as c5, 
            29 as c6, 
            ref_7.student_id as c7, 
            ref_7.student_id2 as c8, 
            ref_7.student_id2 as c9
          from 
            students as ref_7
          where null OR
-- 2016764524
 null) as subq_2
      on (ref_3.student_id2 = subq_2.c0 )
    on (ref_0.student_id4 = subq_1.c0 )
where (atan2
-- 200996683
(
      subq_0.c0,
      ref_6.ttt) ^
-- 1152645729
 IFNULL
-- 1443145325
(
      VALUES
-- 540380270
(
        subq_1.c0),
      case when ref_3.student_id XOR
-- 887077888
 subq_2.c0 then null else null end
        )) 
  or (subq_2.c8 is NULL)