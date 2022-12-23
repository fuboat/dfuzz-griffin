select  
  subq_1.c0 as c0, 
  ref_3.student_id4 as c1, 
  ref_3.xxxxxxxx as c2, 
  case when (1<>1) then LAST_INSERT_ID
-- 266406563
(
      ref_12.xxxxxxxx) else LAST_INSERT_ID
-- 266406563
(
      ref_12.xxxxxxxx) end
     as c3, 
  case when (1<>1) then ref_12.ttt else ref_12.ttt end
     as c4
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id3 as c1, 
          ref_1.student_id4 as c2, 
          ref_1.student_id4 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          88 as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_0.student_id2 as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_0.student_id as c10, 
          ref_1.student_id4 as c11, 
          ref_1.xxxxxxxx as c12, 
          ref_0.student_id2 as c13
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
        where ((1=1)) 
          and (ref_1.ttt >=
-- 1182757514
 ref_1.ttt)) as subq_0
    left join students3 as ref_2
          left join students3 as ref_3
            right join students as ref_4
              right join students as ref_5
                inner join students3 as ref_6
                on (ref_5.student_id = ref_6.student_id4 )
              on (ref_6.ttt &&
-- 418683440
 ref_4.student_id)
            on ((1=1))
          on ((ref_5.student_id3 /
-- 1590058277
 ref_3.xxxxxxxx) 
              and ((ref_4.student_id %
-- 127465302
 ref_2.ttt) 
                and ((ref_3.ttt OR
-- 802957917
 ref_2.xxxxxxxx) 
                  or (ref_4.student_id3 is NULL))))
        left join students as ref_7
                inner join students as ref_8
                on (ref_7.student_id2 = ref_8.student_id )
              inner join students as ref_9
              on ((EXISTS (
                    select  
                        ref_8.student_id3 as c0, 
                        ref_7.student_id2 as c1, 
                        ref_9.student_id2 as c2, 
                        ref_9.student_id3 as c3, 
                        ref_10.student_id4 as c4, 
                        ref_7.student_id3 as c5, 
                        ref_8.student_id2 as c6, 
                        ref_7.student_id2 as c7, 
                        ref_8.student_id3 as c8, 
                        ref_10.ttt as c9, 
                        50 as c10
                      from 
                        students3 as ref_10
                      where (ref_10.xxxxxxxx %
-- 680832439
 ref_10.ttt) 
                        or ((1<>1)))) 
                  and (null ^
-- 1545471647
 (select xxxxxxxx from students3)
                      ))
            inner join students as ref_11
            on (ref_9.student_id /
-- 1590058277
 (select xxxxxxxx from students3)
                  )
          inner join students3 as ref_12
          on (ref_7.student_id = ref_12.student_id4 )
        on ((1<>1))
      right join (select  
            ref_13.student_id2 as c0, 
            (select student_id3 from students)
               as c1
          from 
            students as ref_13
              right join students3 as ref_14
                left join students as ref_15
                on ((ref_14.xxxxxxxx ||
-- 639726136
 ref_14.xxxxxxxx) 
                    or (((1<>1)) 
                      and (ref_14.xxxxxxxx %
-- 94787241
 ref_14.student_id4)))
              on (ref_13.student_id2 is NULL)
          where ref_14.xxxxxxxx &&
-- 1294535618
 ref_15.student_id3) as subq_1
      on (ref_4.student_id = subq_1.c0 )
    on (ref_8.student_id2 |
-- 2012740591
 13)
where ((ref_2.ttt LIKE
-- 1196972692
 ref_3.student_id4) 
    or ((ref_5.student_id3 AND
-- 931752818
 subq_0.c9) 
      and (VALUES
-- 1633359688
(
          subq_0.c11) AND
-- 381321256
 ref_3.xxxxxxxx))) 
  or ((INSTR
-- 27139210
(
        ref_7.student_id,
        (select ttt from students3)
          ) >
-- 895750550
 ref_3.ttt) 
    and (case when subq_0.c1 <>
-- 1829552860
 ref_9.student_id then ref_8.student_id else ref_8.student_id end
         &&
-- 1078347824
 ref_12.ttt))