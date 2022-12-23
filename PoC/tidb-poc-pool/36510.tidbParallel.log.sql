select  
  ref_11.student_id as c0
from 
  (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id3 as c5, 
          ref_1.student_id as c6, 
          ref_2.student_id3 as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id as c10, 
          ref_1.student_id2 as c11, 
          case when EXISTS (
              select  
                  ref_3.ttt as c0, 
                  ref_3.student_id4 as c1
                from 
                  students3 as ref_3
                where ref_3.ttt |
-- 1758050055
 (select xxxxxxxx from students3)
                    ) then ref_1.student_id else ref_1.student_id end
             as c12, 
          ref_1.student_id as c13, 
          ref_0.student_id as c14, 
          ref_1.student_id3 as c15, 
          ref_2.student_id3 as c16
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id3 = ref_2.student_id )
            on ((null !=
-- 89817151
 (select ttt from students3)
                    ) 
                or ((ref_2.student_id is NULL) 
                  and (null <=
-- 1561367670
 null)))
        where ((ref_0.student_id3 >=
-- 469807695
 (select xxxxxxxx from students3)
                ) 
            and (null LIKE
-- 1223662586
 ref_1.student_id3)) 
          and ((1=1))) as subq_0
    inner join students3 as ref_4
            inner join students as ref_5
            on (((ref_4.ttt ||
-- 1662346282
 ref_5.student_id) 
                  and ((ref_4.xxxxxxxx <=
-- 1975834080
 ref_4.ttt) 
                    and ((select xxxxxxxx from students3)
                         ||
-- 1177512816
 ref_4.student_id4))) 
                and ((1=1)))
          inner join students as ref_6
            inner join students3 as ref_7
            on (((ref_7.xxxxxxxx <
-- 715783947
 ref_6.student_id) 
                  or (ref_7.ttt <=
-- 1648197152
 ref_7.student_id4)) 
                or (ref_6.student_id2 >
-- 1135020495
 ref_7.ttt))
          on (ref_7.ttt &
-- 328443677
 ref_7.ttt)
        right join students as ref_8
            inner join students as ref_9
              inner join students3 as ref_10
                left join students as ref_11
                on ((1=1))
              on (ref_10.xxxxxxxx is not NULL)
            on (ref_10.xxxxxxxx OR
-- 1994503341
 ref_10.xxxxxxxx)
          inner join students3 as ref_12
          on (ref_9.student_id2 = ref_12.student_id4 )
        on (null ||
-- 1177512816
 ref_5.student_id)
      right join students3 as ref_13
                right join students as ref_14
                on (ref_13.xxxxxxxx is not NULL)
              left join students as ref_15
                inner join students as ref_16
                  inner join students as ref_17
                  on (ref_16.student_id2 is not NULL)
                on (ref_17.student_id2 is not NULL)
              on (ref_16.student_id <=
-- 677868206
 (select ttt from students3)
                    )
            inner join students as ref_18
              left join students3 as ref_19
              on ((select xxxxxxxx from students3)
                     XOR
-- 1963871372
 (select student_id4 from students3)
                    )
            on (ref_13.xxxxxxxx &&
-- 1406400619
 (select ttt from students3)
                  )
          right join students as ref_20
          on (ref_15.student_id LIKE
-- 1466164434
 ref_13.xxxxxxxx)
        left join students as ref_21
          inner join students3 as ref_22
            inner join students as ref_23
            on (ref_22.ttt <=
-- 1648197152
 ref_23.student_id2)
          on ((ref_23.student_id >
-- 1135020495
 ref_22.ttt) 
              or (ref_22.ttt |
-- 1758050055
 ref_22.xxxxxxxx))
        on (ref_14.student_id3 = ref_21.student_id )
      on ((1<>1))
    on ((ref_21.student_id ^
-- 440689840
 ref_14.student_id2) 
        or (ref_10.ttt <>
-- 162491410
 (select student_id from students)
            ))
where JSON_QUOTE
-- 400029408
(
    case when ref_10.ttt >=
-- 1193490454
 ref_7.xxxxxxxx then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
      ) ^
-- 2084178592
 ref_10.ttt