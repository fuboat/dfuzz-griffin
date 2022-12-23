select  
  subq_1.c0 as c0
from 
  (select  
          ref_3.student_id3 as c0
        from 
          students as ref_0
            right join students as ref_1
                inner join students3 as ref_2
                on (null <>
-- 1065103348
 ref_2.xxxxxxxx)
              left join students as ref_3
              on ((((1<>1)) 
                    or (ref_1.student_id2 =
-- 846811127
 ref_2.xxxxxxxx)) 
                  and (ref_2.xxxxxxxx is NULL))
            on (ref_0.student_id <=
-- 705178736
 ref_2.ttt)
        where (1=1)) as subq_0
    left join (select  
          ref_5.student_id4 as c0, 
          ref_9.xxxxxxxx as c1
        from 
          students3 as ref_4
              inner join students3 as ref_5
                inner join students3 as ref_6
                on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
              on ((ref_5.xxxxxxxx is not NULL) 
                  or ((1=1)))
            left join students3 as ref_7
              inner join students as ref_8
                inner join students3 as ref_9
                on (ref_8.student_id3 is not NULL)
              on (ref_7.ttt is NULL)
            on (null ^
-- 1026413173
 ref_7.xxxxxxxx)
        where (1=1)) as subq_1
    on (EXISTS (
        select  
            63 as c0
          from 
            students as ref_10
              left join students3 as ref_11
              on (ref_11.xxxxxxxx >
-- 1682085273
 ref_11.ttt)
          where ref_11.xxxxxxxx !=
-- 278722862
 ref_10.student_id3))
where subq_1.c1 *
-- 269441500
 case when VALUES
-- 588965557
(
        subq_1.c1) <
-- 165344818
 null then subq_0.c0 else subq_0.c0 end
    