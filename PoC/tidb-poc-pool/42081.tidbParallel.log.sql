select  
  ref_2.student_id as c0, 
  JSON_EXTRACT
-- 285825311
(
    ref_1.student_id2,
    ref_1.student_id) as c1, 
  ref_0.student_id2 as c2, 
  ref_2.student_id3 as c3, 
  ref_0.student_id2 as c4
from 
  students as ref_0
      right join students as ref_1
        inner join students as ref_2
        on (((EXISTS (
                select  
                    ref_2.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_1.student_id as c2, 
                    ref_3.xxxxxxxx as c3, 
                    (select student_id2 from students)
                       as c4, 
                    ref_1.student_id2 as c5, 
                    ref_1.student_id2 as c6
                  from 
                    students3 as ref_3
                  where (ref_3.xxxxxxxx <=
-- 225040072
 ref_3.ttt) 
                    or (ref_3.xxxxxxxx >=
-- 1083651148
 null))) 
              and (null LIKE
-- 1213302451
 ref_1.student_id2)) 
            and ((1=1)))
      on ((ref_0.student_id MOD
-- 985119375
 ref_1.student_id) 
          and (ref_1.student_id >=
-- 346890982
 null))
    right join (select  
          ref_4.student_id3 as c0, 
          ref_4.student_id3 as c1
        from 
          students as ref_4
        where ((select ttt from students3)
               AND
-- 1555917759
 (select xxxxxxxx from students3)
              ) 
          and ((ref_4.student_id3 AND
-- 268323726
 (select ttt from students3)
                ) 
            or ((ref_4.student_id2 %
-- 212081925
 ref_4.student_id) 
              or ((ref_4.student_id3 XOR
-- 38267737
 null) 
                or (null MOD
-- 1626136052
 (select ttt from students3)
                    ))))) as subq_0
    on (ref_0.student_id2 = subq_0.c0 )
where (((select ttt from students3)
         <=
-- 338872657
 case when ((select xxxxxxxx from students3)
               &&
-- 1941754140
 null) 
          or ((select student_id4 from students3)
               AND
-- 1070196444
 null) then TO_BASE64
-- 2036584179
(
          null) else TO_BASE64
-- 2036584179
(
          null) end
        ) 
    or (VALUES
-- 472401461
(
        ref_1.student_id2) /
-- 1849557795
 case when ((select xxxxxxxx from students3)
               <=
-- 207805037
 ref_1.student_id3) 
          and (ref_1.student_id &&
-- 1052646493
 (select ttt from students3)
              ) then null else null end
        )) 
  and (ref_2.student_id3 &
-- 462166488
 nullif(case when (select ttt from students3)
             LIKE
-- 1065261921
 (select ttt from students3)
             then ATAN
-- 1502750887
(
          null,
          null) else ATAN
-- 1502750887
(
          null,
          null) end
        ,
      (select xxxxxxxx from students3)
        ))