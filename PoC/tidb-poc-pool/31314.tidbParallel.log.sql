select  
  subq_1.c1 as c0, 
  81 as c1, 
  ref_1.student_id2 as c2, 
  ref_1.student_id2 as c3, 
  nullif(ref_1.student_id2,
    ref_1.student_id) as c4
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.ttt as c4, 
            (select student_id3 from students)
               as c5, 
            ref_0.student_id4 as c6, 
            ref_0.student_id4 as c7, 
            ref_0.student_id4 as c8, 
            ref_0.ttt as c9
          from 
            students3 as ref_0
          where (1=1)) as subq_0
      right join students as ref_1
      on ((1<>1))
    left join (select  
          ref_2.student_id as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id2 as c5, 
          ref_2.student_id2 as c6
        from 
          students as ref_2
        where (((ref_2.student_id3 *
-- 1695911314
 null) 
              or (ref_2.student_id3 *
-- 3419833
 null)) 
            or (ref_2.student_id is not NULL)) 
          or ((ref_2.student_id is not NULL) 
            or (null LIKE
-- 1196972692
 (select ttt from students3)
                ))) as subq_1
    on (subq_0.c7 MOD
-- 1373383010
 subq_0.c1)
where subq_0.c4 <
-- 1646005542
 JSON_QUOTE
-- 1861190591
(
    case when (subq_0.c2 /
-- 1394263038
 subq_0.c3) 
        or (((subq_0.c1 /
-- 178640984
 subq_0.c3) 
            or (subq_1.c2 &&
-- 261022407
 subq_1.c1)) 
          or (subq_1.c1 |
-- 1597145706
 subq_0.c6)) then subq_0.c3 else subq_0.c3 end
      )