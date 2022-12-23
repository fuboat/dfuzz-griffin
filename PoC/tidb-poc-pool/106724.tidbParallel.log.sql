select  
  ref_3.xxxxxxxx as c0
from 
  (select  
          (select student_id3 from students)
             as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4, 
          coalesce(ref_0.student_id4,
            ref_0.student_id4) as c5, 
          ref_0.ttt as c6, 
          case when (select ttt from students3)
                 >
-- 1493584485
 ref_0.xxxxxxxx then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c7, 
          ref_0.student_id4 as c8, 
          (select student_id4 from students3)
             as c9, 
          (select student_id4 from students3)
             as c10, 
          (select student_id from students)
             as c11, 
          ref_0.ttt as c12
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx is not NULL) 
          or (ref_0.xxxxxxxx /
-- 2119480835
 ref_0.student_id4)) as subq_0
    right join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id as c4, 
            (select student_id4 from students3)
               as c5, 
            ref_1.student_id2 as c6
          from 
            students as ref_1
          where (select ttt from students3)
               XOR
-- 1289592972
 (select ttt from students3)
              ) as subq_1
      left join (select  
                ref_2.student_id3 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id2 as c2
              from 
                students as ref_2
              where null >=
-- 56720771
 null) as subq_2
          left join students3 as ref_3
          on (((select student_id2 from students)
                   is not NULL) 
              and (((ref_3.xxxxxxxx !=
-- 1400264201
 ref_3.xxxxxxxx) 
                  and ((subq_2.c1 %
-- 867493978
 ref_3.xxxxxxxx) 
                    and (ref_3.ttt LIKE
-- 1388540384
 ref_3.xxxxxxxx))) 
                and ((ref_3.xxxxxxxx is not NULL) 
                  or (ref_3.ttt =
-- 252732118
 ref_3.ttt))))
        left join students as ref_4
            left join students3 as ref_5
                  left join students3 as ref_6
                  on (ref_6.xxxxxxxx AND
-- 785548881
 ref_6.xxxxxxxx)
                inner join students as ref_7
                  inner join students as ref_8
                  on ((select xxxxxxxx from students3)
                         OR
-- 19451109
 (select xxxxxxxx from students3)
                        )
                on (ref_6.student_id4 = ref_8.student_id )
              inner join students3 as ref_9
                inner join students as ref_10
                on ((1<>1))
              on (ref_9.ttt =
-- 1145580777
 ref_6.student_id4)
            on (ref_4.student_id = ref_8.student_id )
          inner join students as ref_11
          on (ref_5.ttt <>
-- 815021557
 null)
        on ((ref_9.xxxxxxxx <>
-- 1174060939
 ref_6.ttt) 
            or ((1<>1)))
      on (ref_5.xxxxxxxx >=
-- 611105821
 ref_3.ttt)
    on (subq_2.c0 MOD
-- 1433930114
 subq_0.c1)
where (subq_0.c1 !=
-- 1644693634
 subq_0.c6) 
  or (subq_0.c12 AND
-- 192669635
 case when ref_5.xxxxxxxx =
-- 602188113
 ref_9.xxxxxxxx then JSON_QUOTE
-- 1523833911
(
        case when ref_3.ttt <>
-- 897347940
 subq_0.c12 then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
          ) else JSON_QUOTE
-- 1523833911
(
        case when ref_3.ttt <>
-- 897347940
 subq_0.c12 then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
          ) end
      )