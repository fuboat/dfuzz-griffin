select  
  case when (ref_0.xxxxxxxx AND
-- 559301039
 subq_1.c1) 
      or ((subq_0.c10 is NULL) 
        or ((subq_1.c2 is NULL) 
          or (ref_0.student_id4 |
-- 345367818
 subq_1.c4))) then subq_0.c6 else subq_0.c6 end
     as c0, 
  case when subq_1.c6 is NULL then subq_0.c3 else subq_0.c3 end
     as c1, 
  ref_0.xxxxxxxx as c2
from 
  students3 as ref_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id2 as c8, 
            ref_1.student_id2 as c9, 
            ref_1.student_id as c10, 
            ref_1.student_id3 as c11, 
            ref_1.student_id2 as c12
          from 
            students as ref_1
          where (select xxxxxxxx from students3)
               *
-- 350322227
 (select xxxxxxxx from students3)
              ) as subq_0
      on ((select student_id from students)
             *
-- 1231192379
 ref_0.student_id4)
    right join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.student_id4 as c2, 
          ref_2.xxxxxxxx as c3, 
          (select student_id4 from students3)
             as c4, 
          coalesce(85,
            ref_2.student_id4) as c5, 
          ref_2.xxxxxxxx as c6
        from 
          students3 as ref_2
        where ref_2.ttt ||
-- 1909850543
 ref_2.xxxxxxxx) as subq_1
    on (subq_0.c6 = subq_1.c2 )
where case when (FIND_IN_SET
-- 936621968
(
          ref_0.xxxxxxxx,
          subq_1.c1) &&
-- 1610120709
 subq_1.c6) 
      or (VALUES
-- 332682669
(
          ref_0.xxxxxxxx) >
-- 630668850
 subq_1.c5) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     /
-- 1351797369
 ref_0.xxxxxxxx