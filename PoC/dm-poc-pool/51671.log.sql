select  
  ref_2.student_id3 as c0, 
  ref_4.xxxxxxxx as c1
from 
  students as ref_0
        inner join (select  
                ref_1.student_id4 as c0
              from 
                students3 as ref_1
              where ref_1.student_id4 <
-- 424238335
 ref_1.student_id4) as subq_0
          right join students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx is NULL)
                right join students3 as ref_4
                on (ref_4.xxxxxxxx is NULL)
              inner join students as ref_5
              on (ref_2.student_id3 !=
-- 1804289383
 ref_2.student_id2)
            right join students3 as ref_6
            on (ref_3.student_id4 = ref_6.student_id4 )
          on (subq_0.c0 = ref_5.student_id )
        on (ref_0.student_id = ref_4.student_id4 )
      left join (select  
            ref_8.student_id as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id2 as c2, 
            ref_8.student_id2 as c3, 
            ref_7.student_id as c4, 
            ref_8.student_id2 as c5, 
            ref_8.student_id as c6, 
            ref_8.student_id2 as c7, 
            ref_8.student_id as c8, 
            ref_7.student_id2 as c9, 
            ref_8.student_id as c10
          from 
            students as ref_7
              inner join students as ref_8
              on ((ref_8.student_id <=
-- 719885386
 ref_8.student_id3) 
                  or ((ref_8.student_id2 <
-- 424238335
 ref_8.student_id2) 
                    or ((select xxxxxxxx from students3)
                         LIKE
-- 1967513926
 cast(null as TEXT))))
          where EXISTS (
            select  
                ref_8.student_id as c0
              from 
                students as ref_9
              where ref_8.student_id2 LIKE
-- 1102520059
 cast(null as TEXT))) as subq_1
      on (HEX
-- 2142757034
(
            cast(ref_4.xxxxxxxx as TEXT)) is NULL)
    right join (select  
          ref_10.student_id4 as c0, 
          ref_10.xxxxxxxx as c1, 
          ref_10.xxxxxxxx as c2, 
          ref_10.student_id4 as c3
        from 
          students3 as ref_10
        where (select student_id from students)
             <=
-- 719885386
 ref_10.student_id4) as subq_2
    on (subq_2.c1 is not NULL)
where ref_2.student_id <=
-- 719885386
 subq_1.c4