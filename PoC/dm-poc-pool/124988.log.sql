select  
  ROUND
-- 1129033333
(
    cast(ref_7.xxxxxxxx as TEXT),
    cast(ref_5.student_id4 as INT)) as c0
from 
  students as ref_0
        inner join (select  
              ref_1.xxxxxxxx as c0
            from 
              students3 as ref_1
            where EXISTS (
              select  
                  ref_1.student_id4 as c0, 
                  ref_2.student_id3 as c1
                from 
                  students as ref_2
                where ref_2.student_id2 ==
-- 1189641421
 ref_1.student_id4)) as subq_0
        on (ref_0.student_id !=
-- 1804289383
 ref_0.student_id3)
      inner join students3 as ref_3
          right join students3 as ref_4
            left join students3 as ref_5
            on (ref_4.student_id4 LIKE
-- 783368690
 ref_4.student_id4)
          on (ref_5.xxxxxxxx is NULL)
        inner join students as ref_6
          inner join students3 as ref_7
                inner join students3 as ref_8
                on (ref_7.student_id4 MOD
-- 1365180540
 ref_8.student_id4)
              inner join students as ref_9
              on (ref_7.student_id4 = ref_9.student_id )
            inner join students as ref_10
              left join students3 as ref_11
              on ((ref_11.xxxxxxxx LIKE
-- 2044897763
 ref_10.student_id3) 
                  and (ref_11.student_id4 !=
-- 1804289383
 ref_10.student_id3))
            on (ref_10.student_id <
-- 424238335
 ref_10.student_id2)
          on (74 MOD
-- 1365180540
 ref_10.student_id)
        on (ref_10.student_id <
-- 424238335
 ref_5.student_id4)
      on (ref_11.student_id4 >=
-- 1350490027
 ref_8.student_id4)
    left join students as ref_12
    on (ref_10.student_id3 = ref_12.student_id )
where ref_0.student_id2 <=
-- 719885386
 ref_6.student_id3