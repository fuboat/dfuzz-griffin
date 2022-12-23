select  
  ref_12.student_id4 as c0
from 
  students as ref_0
    inner join students3 as ref_1
              inner join students3 as ref_2
              on ((1<>1))
            inner join students as ref_3
            on ((ref_1.xxxxxxxx LIKE
-- 1967513926
 ref_1.xxxxxxxx) 
                and ((ref_3.student_id2 LIKE
-- 783368690
 ref_1.student_id4) 
                  or ((1=1))))
          inner join students as ref_4
            inner join students3 as ref_5
            on (ref_4.student_id2 is not NULL)
          on ((1<>1))
        inner join students as ref_6
                inner join students3 as ref_7
                on (ref_6.student_id3 = ref_7.student_id4 )
              left join students as ref_8
              on (((EXISTS (
                      select  
                          ref_9.student_id as c0, 
                          ref_9.student_id3 as c1, 
                          ref_9.student_id as c2, 
                          ref_9.student_id2 as c3, 
                          ref_8.student_id as c4, 
                          ref_6.student_id2 as c5, 
                          ref_6.student_id2 as c6, 
                          ref_9.student_id as c7, 
                          ref_8.student_id2 as c8, 
                          ref_6.student_id2 as c9
                        from 
                          students as ref_9
                        where (ref_7.xxxxxxxx LIKE
-- 2044897763
 (select student_id from students)
                              ) 
                          or ((1<>1)))) 
                    and ((1<>1))) 
                  or (ref_8.student_id3 >
-- 1025202362
 ref_6.student_id3))
            inner join students as ref_10
            on (ref_8.student_id is NULL)
          left join students as ref_11
            inner join students3 as ref_12
            on (ref_11.student_id = ref_12.student_id4 )
          on (ref_12.student_id4 LIKE
-- 1102520059
 ref_7.xxxxxxxx)
        on (ref_11.student_id >
-- 1025202362
 ref_6.student_id3)
      left join students as ref_13
      on (ref_6.student_id3 = ref_13.student_id )
    on ((1<>1))
where ((ref_0.student_id2 is not NULL) 
    and (ref_6.student_id2 LIKE
-- 1102520059
 case when ref_8.student_id2 =
-- 596516649
 ref_10.student_id then ref_12.xxxxxxxx else ref_12.xxxxxxxx end
        )) 
  and ((select student_id4 from students3)
       LIKE
-- 1102520059
 ref_12.xxxxxxxx)