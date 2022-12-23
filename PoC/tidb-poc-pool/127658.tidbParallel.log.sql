select  
  subq_1.c15 as c0, 
  subq_0.c8 as c1, 
  subq_0.c8 as c2, 
  subq_0.c4 as c3, 
  subq_0.c7 as c4, 
  subq_1.c1 as c5, 
  subq_1.c12 as c6
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id as c3, 
          ref_0.student_id2 as c4, 
          (select student_id3 from students)
             as c5, 
          ref_2.student_id4 as c6, 
          ref_1.student_id3 as c7, 
          ref_1.student_id2 as c8
        from 
          students as ref_0
            left join students as ref_1
              inner join students3 as ref_2
              on (ref_2.ttt >=
-- 1998586652
 ref_2.xxxxxxxx)
            on (((ref_2.xxxxxxxx <>
-- 2004850422
 ref_2.ttt) 
                  and (ref_1.student_id ||
-- 1455822910
 ref_2.xxxxxxxx)) 
                and (ref_1.student_id3 &
-- 354474841
 ref_2.xxxxxxxx))
        where (1=1)) as subq_0
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_3.student_id2 as c1, 
          case when ref_3.student_id3 &
-- 511066057
 ref_4.student_id3 then ref_5.student_id4 else ref_5.student_id4 end
             as c2, 
          ref_4.student_id3 as c3, 
          84 as c4, 
          ref_3.student_id3 as c5, 
          ref_4.student_id3 as c6, 
          28 as c7, 
          ref_5.student_id4 as c8, 
          ref_3.student_id3 as c9, 
          ref_3.student_id2 as c10, 
          ATAN
-- 416027130
(
            null,
            ref_5.xxxxxxxx) as c11, 
          ref_3.student_id3 as c12, 
          ref_5.xxxxxxxx as c13, 
          ref_3.student_id as c14, 
          ref_5.xxxxxxxx as c15, 
          ref_5.student_id4 as c16
        from 
          students as ref_3
              inner join students as ref_4
              on (ref_4.student_id3 is not NULL)
            right join students3 as ref_5
            on ((ref_5.ttt <>
-- 1721446521
 ref_5.xxxxxxxx) 
                or (ref_5.ttt >
-- 1117248527
 ref_4.student_id2))
        where (ref_3.student_id3 is not NULL) 
          or (ref_3.student_id2 is not NULL)) as subq_1
    on (subq_0.c5 is NULL)
where nullif((select ttt from students3)
      ,
    nullif(null,
      null)) <=
-- 1990268425
 coalesce((select ttt from students3)
      ,
    case when (select ttt from students3)
           OR
-- 109672009
 VALUES
-- 1689977674
(
          subq_1.c15) then case when (select xxxxxxxx from students3)
             ||
-- 1580138223
 subq_0.c1 then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (select xxxxxxxx from students3)
             ||
-- 1580138223
 subq_0.c1 then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      )