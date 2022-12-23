select  
  subq_2.c9 as c0, 
  subq_2.c8 as c1, 
  subq_1.c0 as c2
from 
  (select  
            (select student_id from students)
               as c0
          from 
            students as ref_0
          where ((1<>1)) 
            and ((ref_0.student_id3 &
-- 807869899
 (select ttt from students3)
                  ) 
              or (null &
-- 462166488
 null))) as subq_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id as c1, 
            (select ttt from students3)
               as c2
          from 
            students as ref_1
          where (ref_1.student_id3 ^
-- 129851426
 ref_1.student_id3) 
            or (ref_1.student_id2 <
-- 2045165483
 ref_1.student_id3)) as subq_1
      on (subq_1.c1 &
-- 645202512
 subq_1.c1)
    left join (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id3 as c3, 
          ref_2.student_id3 as c4, 
          ref_2.student_id2 as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id3 as c7, 
          ref_2.student_id3 as c8, 
          93 as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id as c11, 
          ref_2.student_id2 as c12, 
          ref_2.student_id2 as c13, 
          ref_2.student_id as c14, 
          ref_2.student_id2 as c15
        from 
          students as ref_2
        where ref_2.student_id3 LIKE
-- 1999701161
 null) as subq_2
    on ((subq_1.c0 is NULL) 
        and (subq_1.c2 ^
-- 1043376243
 (select xxxxxxxx from students3)
            ))
where (EXISTS (
    select  
        subq_2.c10 as c0
      from 
        students as ref_3
      where TIMESTAMP
-- 340789236
(
          subq_2.c10,
          ref_3.student_id3) ||
-- 973130968
 subq_2.c0)) 
  and (null ||
-- 1614579988
 case when VALUES
-- 1677930180
(
          subq_2.c8) MOD
-- 799838280
 subq_2.c7 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )