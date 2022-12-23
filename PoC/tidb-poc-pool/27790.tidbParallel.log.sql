select  
  subq_2.c2 as c0
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            44 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id3 as c6, 
            ref_0.student_id as c7, 
            ref_0.student_id3 as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id as c10, 
            (select ttt from students3)
               as c11, 
            ref_0.student_id2 as c12, 
            ref_0.student_id as c13, 
            ref_0.student_id as c14
          from 
            students as ref_0
          where ref_0.student_id3 =
-- 2110122439
 null) as subq_0
      right join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id3 as c5, 
            73 as c6
          from 
            students as ref_1
          where EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_1.student_id3 as c1
              from 
                students as ref_2
              where ((ref_2.student_id3 <>
-- 580149776
 null) 
                  or ((select ttt from students3)
                       <>
-- 976112927
 ref_2.student_id)) 
                and (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      (select student_id4 from students3)
                         as c1
                    from 
                      students as ref_3
                    where ((1<>1)) 
                      or (null /
-- 968961127
 (select ttt from students3)
                          ))))) as subq_1
      on (30 is not NULL)
    right join (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id3 as c1, 
          (select student_id from students)
             as c2, 
          ref_4.student_id2 as c3
        from 
          students as ref_4
        where null *
-- 816664702
 (select ttt from students3)
            ) as subq_2
    on (subq_1.c4 <>
-- 2026816104
 LOWER
-- 656856688
(
          subq_0.c9))
where ((1<>1)) 
  or (((subq_1.c3 is NULL) 
      and (subq_0.c11 /
-- 968961127
 subq_0.c11)) 
    and (((subq_0.c11 <
-- 785915741
 subq_0.c0) 
        or (VALUES
-- 1472745083
(
            subq_1.c3) <>
-- 1278547491
 subq_0.c11)) 
      or (subq_0.c11 MOD
-- 990687681
 coalesce(subq_1.c6,
          47))))