select  
  (select student_id4 from students3)
     as c0
from 
  students as ref_0
          right join students3 as ref_1
          on (ref_1.xxxxxxxx AND
-- 1253757415
 ref_1.xxxxxxxx)
        left join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id2 as c4, 
              ref_2.student_id3 as c5, 
              ref_2.student_id3 as c6, 
              ref_2.student_id2 as c7, 
              ref_2.student_id as c8, 
              ref_2.student_id3 as c9, 
              ref_2.student_id as c10, 
              ref_2.student_id2 as c11, 
              ref_2.student_id2 as c12, 
              ref_2.student_id3 as c13
            from 
              students as ref_2
            where ref_2.student_id3 &
-- 297569780
 (select ttt from students3)
                ) as subq_0
        on (subq_0.c11 <
-- 1546136024
 null)
      left join (select  
              ref_4.xxxxxxxx as c0, 
              ref_4.xxxxxxxx as c1, 
              ref_4.student_id4 as c2, 
              ref_4.ttt as c3, 
              ref_4.xxxxxxxx as c4, 
              ref_3.student_id3 as c5, 
              ref_3.student_id2 as c6, 
              ref_3.student_id3 as c7, 
              ref_3.student_id as c8, 
              ref_3.student_id2 as c9, 
              ref_4.student_id4 as c10, 
              ref_4.student_id4 as c11
            from 
              students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id3 = ref_4.student_id4 )
            where (1<>1)) as subq_1
        inner join students as ref_5
        on ((select ttt from students3)
               <=
-- 996561360
 ref_5.student_id)
      on ((subq_1.c3 MOD
-- 1731282077
 ref_1.ttt) 
          and (subq_1.c1 OR
-- 946510393
 subq_1.c2))
    left join (select  
          ref_6.ttt as c0
        from 
          students3 as ref_6
        where ref_6.ttt /
-- 1002708074
 ref_6.student_id4) as subq_2
    on (ref_1.ttt <
-- 2143491591
 ref_0.student_id2)
where VALUES
-- 1233156626
(
    subq_2.c0) *
-- 1607021784
 subq_1.c3