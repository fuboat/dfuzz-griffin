select  
  subq_0.c4 as c0, 
  subq_0.c6 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  (select student_id from students)
     as c4, 
  case when EXISTS (
      select  
          53 as c0
        from 
          (select  
                subq_0.c5 as c0, 
                subq_0.c4 as c1, 
                subq_0.c4 as c2, 
                ref_4.student_id as c3, 
                ref_4.student_id2 as c4
              from 
                students as ref_4
              where subq_0.c1 is not NULL) as subq_1
        where subq_1.c0 is NULL) then subq_0.c5 else subq_0.c5 end
     as c5
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_3.student_id4 as c1, 
        ref_0.student_id2 as c2, 
        ref_1.student_id4 as c3, 
        nullif(nullif(ref_2.student_id4,
            ref_0.student_id2),
          ref_1.student_id4) as c4, 
        ref_0.student_id as c5, 
        ref_2.xxxxxxxx as c6
      from 
        students as ref_0
              inner join students3 as ref_1
              on ((1<>1))
            left join students3 as ref_2
            on (ref_1.student_id4 =
-- 555996658
 ref_0.student_id3)
          inner join students3 as ref_3
          on ((1=1))
      where ref_1.ttt LIKE
-- 860516127
 ref_1.student_id4) as subq_0
where ((subq_0.c3 is not NULL) 
    or ((case when subq_0.c5 is not NULL then null else null end
           XOR
-- 471990783
 (select ttt from students3)
          ) 
      and (subq_0.c6 AND
-- 669908538
 (select xxxxxxxx from students3)
          ))) 
  or (subq_0.c6 >
-- 201690613
 JSON_UNQUOTE
-- 1718930959
(
      case when (subq_0.c3 >=
-- 1781999754
 subq_0.c6) 
          and (subq_0.c5 is not NULL) then subq_0.c6 else subq_0.c6 end
        ))