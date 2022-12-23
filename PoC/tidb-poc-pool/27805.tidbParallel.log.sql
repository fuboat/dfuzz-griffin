WITH 
jennifer_0 AS (select  
    8 as c0, 
    case when null /
-- 441190821
 (select xxxxxxxx from students3)
           then subq_0.c1 else subq_0.c1 end
       as c1, 
    subq_0.c0 as c2, 
    (select student_id3 from students)
       as c3, 
    coalesce(subq_0.c1,
      (select student_id4 from students3)
        ) as c4, 
    IS_UUID
-- 85440562
(
      subq_0.c0) as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c1 as c8
  from 
    (select  
          ref_1.student_id as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
            inner join students as ref_1
              right join students3 as ref_2
              on (ref_2.student_id4 is NULL)
            on ((ref_0.student_id4 !=
-- 1310057911
 ref_0.student_id4) 
                and (((ref_1.student_id2 ||
-- 43768504
 ref_0.ttt) 
                    and ((1<>1))) 
                  and ((1=1))))
        where ((ref_0.xxxxxxxx *
-- 1991516270
 ref_2.xxxxxxxx) 
            or (ref_2.ttt &
-- 1738982993
 ref_2.xxxxxxxx)) 
          or (ref_0.xxxxxxxx <=
-- 241769484
 ref_2.xxxxxxxx)) as subq_0
  where case when subq_0.c1 is NULL then VALUES
-- 1616090023
(
        subq_0.c1) else VALUES
-- 1616090023
(
        subq_0.c1) end
       !=
-- 1310057911
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c9 as c0, 
    subq_1.c9 as c1, 
    subq_1.c6 as c2
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id3 as c3, 
          ref_3.student_id as c4, 
          (select ttt from students3)
             as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id3 as c7, 
          ref_3.student_id2 as c8, 
          32 as c9
        from 
          students as ref_3
        where ref_3.student_id ^
-- 2137798942
 case when ((select ttt from students3)
                   |
-- 209122023
 null) 
              or (ref_3.student_id /
-- 155438144
 ref_3.student_id) then null else null end
            ) as subq_1
  where subq_1.c8 =
-- 1182002039
 case when subq_1.c7 is NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )
select  
    ref_5.c4 as c0, 
    ref_6.student_id2 as c1, 
    15 as c2, 
    ref_6.student_id3 as c3, 
    ref_5.c5 as c4, 
    84 as c5, 
    ref_5.c2 as c6
  from 
    students as ref_4
      inner join jennifer_0 as ref_5
        inner join students as ref_6
        on (ref_5.c4 = ref_6.student_id )
      on (ref_5.c5 <>
-- 1651945308
 ref_5.c5)
  where (ref_4.student_id2 |
-- 1007378125
 ref_5.c3) 
    and ((select xxxxxxxx from students3)
         <=
-- 1456549611
 ref_4.student_id)
