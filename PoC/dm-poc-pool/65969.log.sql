select  
  ref_7.xxxxxxxx as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 783368690
 ref_0.student_id) as subq_0
    right join students3 as ref_1
        left join students as ref_2
                inner join students as ref_3
                on ((ref_2.student_id3 is not NULL) 
                    or ((ref_2.student_id is NULL) 
                      or (ref_3.student_id <
-- 424238335
 ref_2.student_id3)))
              left join students3 as ref_4
              on ((ref_4.xxxxxxxx LIKE
-- 2044897763
 ref_2.student_id3) 
                  and ((ref_3.student_id2 >
-- 1025202362
 ref_2.student_id) 
                    and (ref_4.student_id4 ==
-- 1189641421
 ref_4.student_id4)))
            right join students as ref_5
              inner join students3 as ref_6
              on (ref_6.student_id4 MOD
-- 1365180540
 (select student_id from students)
                    )
            on (ref_3.student_id >
-- 1025202362
 ref_5.student_id3)
          inner join students3 as ref_7
            left join students as ref_8
            on (ref_7.student_id4 = ref_8.student_id )
          on (ref_3.student_id3 = ref_8.student_id )
        on (54 LIKE
-- 1102520059
 ref_4.xxxxxxxx)
      inner join students3 as ref_9
          inner join students3 as ref_10
          on (ref_9.student_id4 !=
-- 1804289383
 ref_10.student_id4)
        left join students3 as ref_11
          left join students3 as ref_12
          on (EXISTS (
              select  
                  ref_13.xxxxxxxx as c0, 
                  ref_13.xxxxxxxx as c1, 
                  ref_12.xxxxxxxx as c2, 
                  ref_11.student_id4 as c3, 
                  ref_11.xxxxxxxx as c4, 
                  ref_12.xxxxxxxx as c5
                from 
                  students3 as ref_13
                where (((1=1)) 
                    or (ref_13.student_id4 !=
-- 1804289383
 ref_11.student_id4)) 
                  and ((1=1))))
        on (((1=1)) 
            or (ref_9.student_id4 !=
-- 1804289383
 ref_11.student_id4))
      on (ref_3.student_id3 ==
-- 1189641421
 ref_4.student_id4)
    on (subq_0.c0 = ref_5.student_id )
where ref_1.student_id4 !=
-- 1804289383
 ref_3.student_id