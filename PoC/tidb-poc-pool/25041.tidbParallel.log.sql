select  
  (select student_id3 from students)
     as c0, 
  ref_15.student_id3 as c1, 
  ref_11.student_id2 as c2, 
  ref_5.student_id as c3, 
  ref_10.student_id3 as c4, 
  repeat
-- 362557630
(
    ref_15.student_id,
    ref_14.ttt) as c5, 
  ref_11.student_id2 as c6
from 
  (select  
          (select student_id4 from students3)
             as c0, 
          subq_0.c1 as c1
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_0
              where null <>
-- 1823089412
 (select ttt from students3)
                  ) as subq_0
        where (select ttt from students3)
             ^
-- 1404196431
 (select ttt from students3)
            ) as subq_1
    inner join students as ref_1
            inner join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
          right join (select  
                ref_3.student_id3 as c0, 
                ref_3.student_id3 as c1, 
                ref_3.student_id3 as c2
              from 
                students as ref_3
              where ref_3.student_id <>
-- 1876855542
 ref_3.student_id2) as subq_2
          on (subq_2.c0 &
-- 1411549676
 (select xxxxxxxx from students3)
                )
        right join students as ref_4
            right join students as ref_5
            on ((1=1))
          inner join students as ref_6
              left join students as ref_7
              on ((1<>1))
            left join students as ref_8
            on (null OR
-- 37487770
 (select ttt from students3)
                  )
          on ((select ttt from students3)
                 XOR
-- 1584710873
 ref_6.student_id3)
        on ((1<>1))
      left join students as ref_9
              left join students as ref_10
                right join students as ref_11
                on ((select xxxxxxxx from students3)
                       &&
-- 160051528
 null)
              on ((select ttt from students3)
                     AND
-- 235649157
 null)
            inner join students3 as ref_12
            on (ref_9.student_id3 is not NULL)
          right join students3 as ref_13
          on (ref_13.xxxxxxxx !=
-- 2145174067
 (select student_id4 from students3)
                )
        inner join students3 as ref_14
          inner join students as ref_15
          on (((1=1)) 
              or ((1=1)))
        on (ref_12.ttt is not NULL)
      on ((1<>1))
    on ((ref_13.xxxxxxxx =
-- 337739299
 ref_14.xxxxxxxx) 
        and (ref_6.student_id >
-- 292218004
 ref_12.ttt))
where VALUES
-- 335635625
(
    ref_14.student_id4) ||
-- 1269400346
 ref_13.ttt