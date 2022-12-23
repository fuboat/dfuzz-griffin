select  
  ref_6.student_id as c0, 
  ref_3.student_id2 as c1, 
  ref_8.student_id2 as c2
from 
  (select  
          ref_2.student_id as c0
        from 
          students as ref_0
            right join students as ref_1
              right join students as ref_2
              on ((select ttt from students3)
                     <>
-- 905890241
 null)
            on (83 is not NULL)
        where WEIGHT_STRING
-- 1970372897
(
            (select ttt from students3)
              ) !=
-- 1139192954
 ref_1.student_id) as subq_0
    right join students as ref_3
      left join (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id as c2, 
              ref_4.student_id as c3
            from 
              students as ref_4
            where null %
-- 1023421465
 ref_4.student_id2) as subq_1
        right join students as ref_5
              right join students as ref_6
              on (ref_6.student_id3 =
-- 1883563305
 (select xxxxxxxx from students3)
                    )
            left join students as ref_7
            on ((ref_6.student_id is NULL) 
                and (((ref_5.student_id3 !=
-- 1261732794
 ref_5.student_id) 
                    or ((select ttt from students3)
                         |
-- 893764120
 null)) 
                  and ((select xxxxxxxx from students3)
                       <>
-- 648774058
 ref_7.student_id)))
          inner join students as ref_8
          on ((1<>1))
        on (subq_1.c3 = ref_6.student_id )
      on (VALUES
-- 892971750
(
            ref_3.student_id3) >
-- 1500005884
 ref_7.student_id2)
    on (SHA1
-- 1472935064
(
          ref_5.student_id) >
-- 416292561
 upper
-- 593387662
(
          (select ttt from students3)
            ))
where subq_1.c2 <=
-- 1589409571
 ref_8.student_id3