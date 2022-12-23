select  
  ref_6.student_id4 as c0, 
  ref_3.ttt as c1, 
  ref_5.student_id as c2
from 
  (select  
            ref_1.student_id as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.xxxxxxxx as c2
          from 
            students3 as ref_0
                inner join students as ref_1
                on ((ref_0.student_id4 OR
-- 291501092
 ref_0.xxxxxxxx) 
                    and (((1<>1)) 
                      or ((1=1))))
              inner join students3 as ref_2
              on (ref_1.student_id2 is not NULL)
          where ((1=1)) 
            or ((1=1))) as subq_0
      inner join students3 as ref_3
                left join students3 as ref_4
                on ((select xxxxxxxx from students3)
                       &
-- 526055435
 ref_3.student_id4)
              inner join students as ref_5
              on (ref_5.student_id2 <>
-- 156275812
 ref_4.xxxxxxxx)
            inner join students3 as ref_6
            on (ref_3.xxxxxxxx <>
-- 2040718861
 ref_6.ttt)
          right join students as ref_7
          on ((ref_6.xxxxxxxx is not NULL) 
              or (ref_3.xxxxxxxx =
-- 2110122439
 ref_4.xxxxxxxx))
        inner join (select  
              ref_8.xxxxxxxx as c0
            from 
              students3 as ref_8
            where ref_8.xxxxxxxx is not NULL) as subq_1
        on ((1<>1))
      on (ref_5.student_id2 OR
-- 291501092
 subq_0.c1)
    right join (select  
          ref_9.student_id2 as c0, 
          ref_10.student_id3 as c1, 
          51 as c2, 
          ref_12.ttt as c3, 
          ref_9.student_id3 as c4, 
          (select student_id4 from students3)
             as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_11.ttt as c7, 
          ref_10.student_id3 as c8, 
          ref_10.student_id as c9, 
          ref_11.xxxxxxxx as c10, 
          ref_12.student_id4 as c11
        from 
          students as ref_9
              left join students as ref_10
              on ((1<>1))
            right join students3 as ref_11
              inner join students3 as ref_12
              on (ref_11.ttt = ref_12.ttt )
            on (ref_12.xxxxxxxx XOR
-- 1173404700
 ref_11.ttt)
        where (ref_9.student_id2 >=
-- 1412609598
 ref_12.xxxxxxxx) 
          and (ref_11.xxxxxxxx !=
-- 1813284967
 (select student_id from students)
              )) as subq_2
    on (subq_2.c3 is not NULL)
where subq_0.c1 =
-- 2110122439
 case when NULLIF
-- 1638601241
(
        subq_2.c6,
        subq_0.c0) /
-- 506059129
 (select xxxxxxxx from students3)
         then JSON_QUOTE
-- 1518962500
(
      case when (1=1) then case when subq_2.c3 AND
-- 1555917759
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           else case when subq_2.c3 AND
-- 1555917759
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           end
        ) else JSON_QUOTE
-- 1518962500
(
      case when (1=1) then case when subq_2.c3 AND
-- 1555917759
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           else case when subq_2.c3 AND
-- 1555917759
 ref_3.ttt then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           end
        ) end
    