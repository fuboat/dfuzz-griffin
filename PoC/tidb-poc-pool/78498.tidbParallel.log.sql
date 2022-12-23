select  
  subq_0.c4 as c0, 
  subq_0.c7 as c1, 
  subq_0.c7 as c2, 
  subq_2.c2 as c3, 
  subq_0.c9 as c4, 
  subq_0.c4 as c5, 
  subq_2.c4 as c6, 
  coalesce(subq_2.c1,
    null) as c7
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          least
-- 1254219413
(
            67,
            ref_0.ttt) as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_0.student_id4 as c7, 
          ref_0.student_id4 as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.ttt as c10
        from 
          students3 as ref_0
        where (ref_0.student_id4 ||
-- 1299665654
 ref_0.xxxxxxxx) 
          or (ref_0.ttt XOR
-- 132520821
 ref_0.ttt)) as subq_0
    right join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2
          from 
            students as ref_1
          where null =
-- 1170243543
 (select ttt from students3)
              ) as subq_1
      right join (select  
            ref_2.xxxxxxxx as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_2.ttt as c2, 
            ref_2.ttt as c3, 
            ref_2.student_id4 as c4, 
            (select student_id2 from students)
               as c5, 
            (select xxxxxxxx from students3)
               as c6, 
            ref_2.xxxxxxxx as c7
          from 
            students3 as ref_2
          where (ref_2.student_id4 =
-- 1117248527
 ref_2.student_id4) 
            and ((ref_2.student_id4 <=
-- 1721446521
 ref_2.xxxxxxxx) 
              or ((1<>1)))) as subq_2
      on (case when subq_2.c3 |
-- 1209004130
 subq_1.c2 then subq_1.c0 else subq_1.c0 end
             XOR
-- 1992301602
 subq_2.c7)
    on (subq_0.c7 = subq_2.c4 )
where ((VALUES
-- 755192278
(
        subq_0.c10) >=
-- 965838862
 subq_2.c7) 
    or (tan
-- 1634051376
(
        subq_1.c2) XOR
-- 356529569
 subq_2.c0)) 
  and (subq_2.c1 >
-- 1803703534
 QUOTE
-- 1350957627
(
      subq_2.c3))