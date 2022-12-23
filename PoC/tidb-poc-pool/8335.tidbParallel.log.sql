select  
  ref_3.xxxxxxxx as c0, 
  log
-- 1481928805
(
    ref_3.ttt,
    ref_3.xxxxxxxx) as c1, 
  case when subq_0.c2 is not NULL then subq_1.c1 else subq_1.c1 end
     as c2, 
  ref_3.xxxxxxxx as c3, 
  subq_0.c1 as c4, 
  subq_1.c1 as c5, 
  ref_3.student_id4 as c6, 
  ref_3.student_id4 as c7, 
  ref_3.xxxxxxxx as c8, 
  case when (subq_1.c2 is NULL) 
      or (ref_3.ttt AND
-- 46501797
 case when (1=1) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
          ) then subq_1.c4 else subq_1.c4 end
     as c9, 
  subq_1.c0 as c10, 
  ref_3.student_id4 as c11, 
  subq_1.c1 as c12, 
  (select student_id3 from students)
     as c13, 
  subq_0.c2 as c14, 
  subq_1.c1 as c15, 
  ref_3.student_id4 as c16, 
  subq_0.c0 as c17, 
  subq_0.c0 as c18, 
  subq_0.c2 as c19
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 <>
-- 740624270
 ref_0.student_id4) as subq_0
    right join (select  
            ref_1.student_id3 as c0, 
            ref_2.student_id4 as c1, 
            ref_2.xxxxxxxx as c2, 
            29 as c3, 
            ref_1.student_id3 as c4
          from 
            students as ref_1
              right join students3 as ref_2
              on ((1=1))
          where ref_1.student_id2 is NULL) as subq_1
      right join students3 as ref_3
      on (subq_1.c2 = ref_3.xxxxxxxx )
    on (subq_0.c1 LIKE
-- 928062726
 subq_1.c4)
where coalesce(subq_1.c0,
    case when JSON_QUOTE
-- 275358849
(
          case when (ref_3.ttt !=
-- 2024473471
 subq_0.c0) 
              or (subq_0.c0 >
-- 1825656873
 null) then subq_1.c2 else subq_1.c2 end
            ) >
-- 299799939
 subq_0.c0 then (select student_id from students)
         else (select student_id from students)
         end
      ) ^
-- 1030775995
 subq_0.c0