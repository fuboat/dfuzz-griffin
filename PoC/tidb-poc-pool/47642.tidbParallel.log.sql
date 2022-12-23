select  
  case when null ||
-- 863855284
 null then subq_1.c2 else subq_1.c2 end
     as c0
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        (select student_id2 from students)
           as c1, 
        subq_0.c0 as c2
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where (ref_0.student_id3 *
-- 935871402
 ref_0.student_id2) 
                and (ref_0.student_id3 <>
-- 1023586319
 null)) as subq_0
          right join students3 as ref_1
          on ((1<>1))
      where case when (select xxxxxxxx from students3)
               <=
-- 899412819
 ref_1.xxxxxxxx then ref_1.student_id4 else ref_1.student_id4 end
           <
-- 1333726965
 FIND_IN_SET
-- 2037403472
(
          ref_1.student_id4,
          null)) as subq_1
where (VALUES
-- 1725317249
(
      subq_1.c1) AND
-- 335322394
 case when subq_1.c2 is not NULL then CONCAT
-- 95989935
(
        null,
        case when EXISTS (
            select  
                ref_2.ttt as c0, 
                subq_1.c1 as c1, 
                ref_2.student_id4 as c2, 
                ref_2.student_id4 as c3, 
                subq_1.c0 as c4, 
                subq_1.c2 as c5, 
                ref_2.ttt as c6, 
                ref_2.ttt as c7, 
                46 as c8, 
                ref_2.xxxxxxxx as c9, 
                subq_1.c1 as c10, 
                ref_2.ttt as c11, 
                ref_2.xxxxxxxx as c12
              from 
                students3 as ref_2
              where ref_2.ttt is not NULL) then null else null end
          ) else CONCAT
-- 95989935
(
        null,
        case when EXISTS (
            select  
                ref_2.ttt as c0, 
                subq_1.c1 as c1, 
                ref_2.student_id4 as c2, 
                ref_2.student_id4 as c3, 
                subq_1.c0 as c4, 
                subq_1.c2 as c5, 
                ref_2.ttt as c6, 
                ref_2.ttt as c7, 
                46 as c8, 
                ref_2.xxxxxxxx as c9, 
                subq_1.c1 as c10, 
                ref_2.ttt as c11, 
                ref_2.xxxxxxxx as c12
              from 
                students3 as ref_2
              where ref_2.ttt is not NULL) then null else null end
          ) end
      ) 
  or (subq_1.c0 >=
-- 2114168275
 (select student_id from students)
      )