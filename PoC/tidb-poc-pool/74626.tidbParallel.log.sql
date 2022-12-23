select  
  subq_1.c0 as c0
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx !=
-- 2073829296
 ref_0.student_id)
        where ((1=1)) 
          and ((EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_0.student_id as c1, 
                  ref_2.student_id4 as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_2.student_id4 as c4, 
                  ref_1.xxxxxxxx as c5, 
                  ref_1.ttt as c6, 
                  ref_2.student_id4 as c7, 
                  ref_1.ttt as c8, 
                  ref_2.xxxxxxxx as c9, 
                  ref_1.student_id4 as c10, 
                  ref_1.ttt as c11, 
                  ref_2.student_id4 as c12, 
                  ref_0.student_id2 as c13, 
                  ref_1.ttt as c14, 
                  ref_2.xxxxxxxx as c15, 
                  ref_0.student_id2 as c16, 
                  ref_1.student_id4 as c17
                from 
                  students3 as ref_2
                where ref_2.ttt &&
-- 1960539718
 ref_2.ttt)) 
            or ((1<>1)))) as subq_0
    right join (select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2
        from 
          students as ref_3
        where ref_3.student_id2 <
-- 996689980
 (select student_id4 from students3)
            ) as subq_1
    on (subq_1.c2 >=
-- 1927874975
 subq_0.c0)
where case when subq_0.c1 LIKE
-- 214403805
 subq_1.c0 then JSON_QUOTE
-- 1701431906
(
      case when subq_1.c0 &&
-- 803274436
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        ) else JSON_QUOTE
-- 1701431906
(
      case when subq_1.c0 &&
-- 803274436
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        ) end
     <
-- 1533366506
 case when null OR
-- 1129656473
 (select ttt from students3)
         then MAKEDATE
-- 210212628
(
      pow
-- 1124233667
(
        (select ttt from students3)
          ,
        null),
      subq_0.c1) else MAKEDATE
-- 210212628
(
      pow
-- 1124233667
(
        (select ttt from students3)
          ,
        null),
      subq_0.c1) end
    