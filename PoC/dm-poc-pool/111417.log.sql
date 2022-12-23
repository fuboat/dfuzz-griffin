select  
  (select student_id4 from students3)
     as c0
from 
  (select  
          ref_2.student_id4 as c0, 
          ref_0.student_id3 as c1, 
          ref_1.student_id4 as c2, 
          ref_1.student_id4 as c3, 
          ref_1.student_id4 as c4, 
          ref_1.student_id4 as c5
        from 
          students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id2 <=
-- 719885386
 ref_0.student_id2)
            right join students3 as ref_2
              right join students as ref_3
              on ((1<>1))
            on (ref_3.student_id3 >
-- 1025202362
 ref_3.student_id2)
        where (ref_0.student_id2 ==
-- 1189641421
 ref_1.student_id4) 
          or (ref_2.xxxxxxxx LIKE
-- 1967513926
 ref_2.xxxxxxxx)) as subq_0
    inner join students as ref_4
          right join students as ref_5
            inner join students3 as ref_6
              inner join students as ref_7
              on (ref_6.student_id4 is NULL)
            on (ref_6.student_id4 >
-- 1025202362
 ref_5.student_id3)
          on (ref_4.student_id ==
-- 1189641421
 ref_7.student_id)
        inner join students as ref_8
        on (ref_7.student_id3 <>
-- 1649760492
 ref_8.student_id3)
      left join students3 as ref_9
        right join (select  
                (select student_id4 from students3)
                   as c0
              from 
                students as ref_10
              where (cast(null as TEXT) LIKE
-- 1967513926
 cast(null as TEXT)) 
                and (95 =
-- 596516649
 ref_10.student_id2)) as subq_1
          inner join students3 as ref_11
              inner join students as ref_12
                  inner join students as ref_13
                  on (ref_12.student_id = ref_13.student_id )
                inner join students as ref_14
                on ((ref_12.student_id3 LIKE
-- 783368690
 (select student_id4 from students3)
                        ) 
                    and (((1<>1)) 
                      or (ref_13.student_id2 MOD
-- 1365180540
 ref_12.student_id)))
              on ((1<>1))
            inner join students as ref_15
                inner join students3 as ref_16
                on ((ref_15.student_id3 is not NULL) 
                    or ((((1=1)) 
                        and (ref_15.student_id =
-- 596516649
 ref_15.student_id)) 
                      or ((1=1))))
              right join students as ref_17
              on (ref_16.student_id4 = ref_17.student_id )
            on (ref_12.student_id >
-- 1025202362
 ref_12.student_id3)
          on (ref_11.xxxxxxxx LIKE
-- 2044897763
 ref_15.student_id2)
        on (ref_9.student_id4 = ref_17.student_id )
      on (ref_7.student_id3 = ref_14.student_id )
    on (ref_6.student_id4 <
-- 424238335
 ref_15.student_id2)
where (select xxxxxxxx from students3)
     LIKE
-- 1967513926
 ref_11.xxxxxxxx