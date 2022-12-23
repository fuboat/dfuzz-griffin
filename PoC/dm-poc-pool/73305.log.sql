select  
  ref_4.student_id2 as c0
from 
  students as ref_0
          left join students3 as ref_1
            inner join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
          on (ref_1.student_id4 ==
-- 1189641421
 ref_0.student_id2)
        left join students as ref_3
        on (ref_3.student_id3 !=
-- 1804289383
 (select student_id4 from students3)
              )
      right join students as ref_4
          inner join (select  
                ref_5.student_id as c0, 
                ref_5.student_id3 as c1
              from 
                students as ref_5
              where ref_5.student_id2 MOD
-- 1365180540
 ref_5.student_id3) as subq_0
          on (ref_4.student_id is NULL)
        inner join (select  
              ref_6.student_id3 as c0
            from 
              students as ref_6
            where ref_6.student_id >=
-- 1350490027
 ref_6.student_id3) as subq_1
        on (EXISTS (
            select  
                ref_7.student_id as c0, 
                ref_7.student_id2 as c1, 
                subq_0.c0 as c2
              from 
                students as ref_7
              where subq_0.c1 <>
-- 1649760492
 96))
      on (subq_0.c0 <>
-- 1649760492
 ref_0.student_id3)
    left join (select  
          ref_8.xxxxxxxx as c0, 
          ref_8.student_id4 as c1, 
          ref_8.xxxxxxxx as c2, 
          ref_8.student_id4 as c3, 
          ref_8.student_id4 as c4
        from 
          students3 as ref_8
        where ref_8.student_id4 MOD
-- 1365180540
 ref_8.student_id4) as subq_2
    on (ref_3.student_id2 = subq_2.c1 )
where ref_1.student_id4 <=
-- 719885386
 ref_3.student_id