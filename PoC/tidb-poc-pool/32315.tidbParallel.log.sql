select  
  coalesce(subq_0.c2,
    ref_8.xxxxxxxx) as c0, 
  ref_6.xxxxxxxx as c1, 
  ref_10.student_id2 as c2, 
  coalesce(ref_10.student_id3,
    23) as c3, 
  ref_9.student_id4 as c4, 
  63 as c5, 
  ref_5.student_id as c6, 
  ref_11.student_id2 as c7
from 
  students as ref_0
      right join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.student_id4 as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_1.student_id4 as c5, 
            ref_1.xxxxxxxx as c6, 
            (select student_id from students)
               as c7, 
            ref_1.xxxxxxxx as c8, 
            ref_1.student_id4 as c9, 
            ref_1.student_id4 as c10, 
            ref_1.ttt as c11, 
            ref_1.ttt as c12, 
            73 as c13, 
            ref_1.student_id4 as c14, 
            ref_1.ttt as c15, 
            ref_1.xxxxxxxx as c16, 
            66 as c17, 
            ref_1.xxxxxxxx as c18, 
            ref_1.ttt as c19
          from 
            students3 as ref_1
          where (ref_1.xxxxxxxx >
-- 1701169957
 ref_1.ttt) 
            or (ref_1.xxxxxxxx /
-- 402263674
 ref_1.xxxxxxxx)) as subq_0
      on (ref_0.student_id = subq_0.c3 )
    left join (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_2.ttt as c3, 
              ref_2.xxxxxxxx as c4
            from 
              students3 as ref_2
            where ref_2.ttt AND
-- 1734415930
 ref_2.ttt) as subq_1
        left join students as ref_3
            inner join students3 as ref_4
              inner join students as ref_5
                inner join students3 as ref_6
                on ((((select student_id4 from students3)
                           >=
-- 1702750723
 ref_6.student_id4) 
                      and (ref_5.student_id3 /
-- 546500941
 ref_6.ttt)) 
                    and ((1<>1)))
              on (ref_6.ttt ||
-- 2038531336
 ref_5.student_id3)
            on (ref_3.student_id3 = ref_4.student_id4 )
          inner join students as ref_7
          on ((ref_6.xxxxxxxx %
-- 1133126168
 ref_4.xxxxxxxx) 
              and ((1<>1)))
        on (ref_4.xxxxxxxx OR
-- 1523783727
 subq_1.c2)
      right join students3 as ref_8
            left join students3 as ref_9
              left join students as ref_10
                left join students as ref_11
                on ((select xxxxxxxx from students3)
                       >
-- 1083651148
 ref_11.student_id3)
              on (ref_9.xxxxxxxx AND
-- 1213302451
 ref_11.student_id2)
            on (ref_10.student_id3 *
-- 2042173528
 ref_9.xxxxxxxx)
          inner join students as ref_12
            inner join students as ref_13
            on ((ref_13.student_id2 is NULL) 
                and ((select ttt from students3)
                     MOD
-- 142611409
 ref_13.student_id))
          on (ref_11.student_id = ref_13.student_id )
        inner join students3 as ref_14
        on (ref_8.ttt <>
-- 2040718861
 ref_8.ttt)
      on (ref_14.xxxxxxxx <=
-- 156275812
 ref_9.xxxxxxxx)
    on (repeat
-- 776976024
(
          subq_0.c6,
          ref_11.student_id) =
-- 888906197
 ref_4.student_id4)
where VALUES
-- 1746943939
(
    subq_0.c5) ||
-- 2088207128
 case when subq_0.c19 <=
-- 423873964
 61 then ref_10.student_id3 else ref_10.student_id3 end
    