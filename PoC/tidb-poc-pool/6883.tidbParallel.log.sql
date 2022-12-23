select  
  subq_1.c1 as c0, 
  CHAR_LENGTH
-- 2021303708
(
    subq_1.c1) as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3, 
  subq_1.c0 as c4
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4
        from 
          students as ref_0
        where (ref_0.student_id2 OR
-- 1708302647
 (select xxxxxxxx from students3)
              ) 
          and (((1<>1)) 
            and ((select ttt from students3)
                 <>
-- 1665947468
 ref_0.student_id3))) as subq_0
    right join (select  
          ref_1.student_id4 as c0, 
          ref_2.student_id4 as c1
        from 
          students3 as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx is NULL)
        where ref_2.ttt OR
-- 1877565100
 null) as subq_1
    on (EXISTS (
        select  
            subq_1.c0 as c0, 
            subq_1.c1 as c1, 
            ref_3.student_id3 as c2, 
            subq_1.c1 as c3, 
            ref_3.student_id3 as c4, 
            subq_1.c1 as c5
          from 
            students as ref_3
          where (1=1)))
where (null %
-- 1653377373
 (select xxxxxxxx from students3)
      ) 
  or (case when case when (1<>1) then subq_1.c1 else subq_1.c1 end
           MOD
-- 1941690360
 null then JSON_KEYS
-- 1351777724
(
        (select ttt from students3)
          ,
        subq_0.c1) else JSON_KEYS
-- 1351777724
(
        (select ttt from students3)
          ,
        subq_0.c1) end
       ^
-- 2037770478
 coalesce(MAKE_SET
-- 297510827
(
        (select xxxxxxxx from students3)
          ,
        (select ttt from students3)
          ),
      VALUES
-- 1189852888
(
        subq_0.c4)))