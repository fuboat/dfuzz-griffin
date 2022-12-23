select  
  subq_1.c1 as c0, 
  subq_1.c1 as c1, 
  subq_1.c3 as c2, 
  nullif(subq_0.c0,
    case when case when (select ttt from students3)
               OR
-- 120027587
 subq_1.c1 then subq_1.c1 else subq_1.c1 end
           MOD
-- 1897561770
 subq_0.c0 then nullif(subq_1.c3,
        subq_1.c5) else nullif(subq_1.c3,
        subq_1.c5) end
      ) as c3, 
  subq_0.c0 as c4
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ((1<>1)) 
          and (((1<>1)) 
            and (ref_0.student_id4 is NULL))) as subq_0
    inner join (select  
          ref_5.student_id as c0, 
          ref_1.ttt as c1, 
          VALUES
-- 1704702779
(
            ref_3.student_id3) as c2, 
          88 as c3, 
          83 as c4, 
          ref_3.student_id as c5
        from 
          students3 as ref_1
                inner join students3 as ref_2
                  left join students as ref_3
                  on (ref_2.student_id4 = ref_3.student_id )
                on ((1<>1))
              left join students3 as ref_4
              on (ref_2.ttt = ref_4.ttt )
            right join students as ref_5
            on (ref_3.student_id3 is NULL)
        where (1=1)) as subq_1
    on (((subq_0.c0 <>
-- 130456799
 subq_1.c3) 
          or (subq_1.c0 >=
-- 190770737
 subq_1.c0)) 
        or (subq_1.c2 =
-- 1471551939
 subq_1.c1))
where subq_1.c1 XOR
-- 7297277
 subq_1.c2