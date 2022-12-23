select  
  subq_0.c1 as c0, 
  nullif(ref_4.student_id2,
    ref_4.student_id3) as c1, 
  coalesce(subq_0.c1,
    (select student_id4 from students3)
      ) as c2, 
  ref_4.student_id2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  ref_4.student_id3 as c7, 
  ref_4.student_id as c8, 
  ref_4.student_id3 as c9, 
  INET6_NTOA
-- 1392052732
(
    coalesce((select xxxxxxxx from students3)
        ,
      case when EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_4.student_id3 as c1, 
              ref_5.student_id3 as c2, 
              ref_6.xxxxxxxx as c3, 
              (select ttt from students3)
                 as c4, 
              49 as c5, 
              ref_4.student_id2 as c6, 
              subq_0.c0 as c7, 
              ref_5.student_id2 as c8, 
              ref_4.student_id3 as c9, 
              ref_4.student_id as c10, 
              ref_5.student_id as c11, 
              subq_0.c1 as c12, 
              ref_5.student_id3 as c13, 
              ref_4.student_id as c14, 
              ref_5.student_id2 as c15, 
              ref_5.student_id as c16
            from 
              students as ref_5
                left join students3 as ref_6
                on ((subq_0.c0 LIKE
-- 1226064959
 ref_6.xxxxxxxx) 
                    or (ref_6.ttt |
-- 1098809452
 (select xxxxxxxx from students3)
                        ))
            where ref_4.student_id >
-- 459860081
 ref_6.ttt) then coalesce(null,
          (select xxxxxxxx from students3)
            ) else coalesce(null,
          (select xxxxxxxx from students3)
            ) end
        )) as c10, 
  subq_0.c2 as c11, 
  ref_4.student_id as c12, 
  subq_0.c1 as c13, 
  mod
-- 114764032
(
    ref_4.student_id,
    (select ttt from students3)
      ) as c14
from 
  (select  
          ref_3.student_id4 as c0, 
          (select student_id from students)
             as c1, 
          ref_1.student_id3 as c2
        from 
          students3 as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_1.student_id3 !=
-- 1802148194
 (select student_id from students)
                      )
              on ((ref_1.student_id3 ||
-- 488059543
 ref_0.xxxxxxxx) 
                  or (ref_2.xxxxxxxx &&
-- 957893884
 ref_2.ttt))
            left join students3 as ref_3
            on (ref_1.student_id3 = ref_3.student_id4 )
        where case when ref_0.ttt <=
-- 310123202
 ref_2.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
             >
-- 1597229291
 ref_2.xxxxxxxx) as subq_0
    left join students as ref_4
    on (subq_0.c2 = ref_4.student_id )
where (ref_4.student_id is not NULL) 
  or ((YEARWEEK
-- 634375222
(
        case when subq_0.c1 >
-- 1228015056
 subq_0.c2 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) !=
-- 1767261420
 VALUES
-- 218233570
(
        ref_4.student_id2)) 
    or (subq_0.c0 is NULL))