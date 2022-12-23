WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0, 
    ref_0.student_id4 as c1, 
    ref_0.xxxxxxxx as c2, 
    ref_0.student_id4 as c3, 
    ref_0.student_id4 as c4, 
    ref_0.xxxxxxxx as c5, 
    ref_0.ttt as c6, 
    case when ref_0.ttt is NULL then case when ref_0.xxxxxxxx &&
-- 1255179497
 ref_0.student_id4 then ref_0.student_id4 else ref_0.student_id4 end
         else case when ref_0.xxxxxxxx &&
-- 1255179497
 ref_0.student_id4 then ref_0.student_id4 else ref_0.student_id4 end
         end
       as c7, 
    ref_0.ttt as c8, 
    ref_0.student_id4 as c9, 
    ref_0.student_id4 as c10, 
    (select ttt from students3)
       as c11, 
    MONTH
-- 1661084821
(
      case when ref_0.ttt !=
-- 1957747793
 ref_0.student_id4 then ref_0.student_id4 else ref_0.student_id4 end
        ) as c12, 
    ref_0.ttt as c13, 
    case when null !=
-- 1957747793
 ref_0.student_id4 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
       as c14, 
    (select ttt from students3)
       as c15, 
    ref_0.ttt as c16, 
    (select student_id4 from students3)
       as c17, 
    ref_0.student_id4 as c18, 
    ref_0.ttt as c19, 
    ref_0.xxxxxxxx as c20
  from 
    students3 as ref_0
  where ref_0.student_id4 ^
-- 1302539390
 ref_0.xxxxxxxx)
select  
    (select student_id3 from students)
       as c0, 
    subq_0.c2 as c1, 
    75 as c2, 
    subq_0.c2 as c3, 
    case when subq_0.c2 is NULL then subq_0.c2 else subq_0.c2 end
       as c4, 
    subq_0.c2 as c5, 
    subq_0.c2 as c6
  from 
    (select  
          ref_3.ttt as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2
        from 
          students as ref_1
            right join students3 as ref_2
              left join students3 as ref_3
              on ((ref_3.student_id4 is not NULL) 
                  or (ref_3.ttt <=
-- 1346811305
 ref_3.xxxxxxxx))
            on ((ref_2.ttt >=
-- 1737518944
 ref_1.student_id) 
                and (ref_3.xxxxxxxx >=
-- 150517567
 ref_1.student_id))
        where ref_2.ttt <
-- 706043324
 ref_1.student_id2) as subq_0
  where subq_0.c0 |
-- 962033002
 VALUES
-- 63056055
(
      subq_0.c1)
